// ignore_for_file: avoid_web_libraries_in_flutter

import 'dart:convert';
import 'dart:html' as html;
import 'dart:ui_web' as ui;

import 'package:flutter/material.dart';
import 'package:cargo_3d_container/shared/boxes_cache.dart';

class React3DView extends StatelessWidget {
  final String url;
  const React3DView({super.key, required this.url});

  static bool _registered = false;
  static bool _listenerAdded = false;

  // ✅ prevents duplicate sending
  static bool _boxesSent = false;

  void _sendBoxesToReact(html.IFrameElement iframe) {
    final data = boxesJsonCache;
    

    if (data == null || data.isEmpty) {
      print("⚠️ No boxesJsonCache found to send");
      return;
    }

    final message = {
      "type": "FLUTTER_BOXES",
      "payload": data, // json string
    };

    print("✅ Sending boxes to React: length=${data.length}");

  

    // Also send as string (extra safe)
    iframe.contentWindow?.postMessage(jsonEncode(message), "*");
  }

  @override
  Widget build(BuildContext context) {
    const viewType = "react-iframe-view";

    if (!_registered) {
      ui.platformViewRegistry.registerViewFactory(viewType, (int viewId) {
        final iframe = html.IFrameElement()
          ..id = "reactIframe"
          ..src = url
          ..style.border = "none"
          ..style.width = "100%"
          ..style.height = "100%";

        iframe.onLoad.listen((event) {
          print("✅ IFRAME LOADED: ${iframe.src}");

          // ✅ reset flag on iframe reload
          _boxesSent = false;
        });

        // ✅ Add listener ONCE
        if (!_listenerAdded) {
          _listenerAdded = true;

          html.window.onMessage.listen((event) {
            print("🔥 RAW MESSAGE: ${event.data}");

            final msg = event.data;

            dynamic data;
            try {
              data = (msg is String) ? jsonDecode(msg) : msg;
            } catch (_) {
              data = msg;
            }

            // ✅ Only send once after REACT_READY
            if (data is Map && data["type"] == "REACT_READY") {
              if (_boxesSent) return;   // ✅ STOP duplicates
              _boxesSent = true;

              print("✅ Received REACT_READY from React");
              _sendBoxesToReact(iframe);
            }
          });
        }

        return iframe;
      });

      _registered = true;
    }

    return const HtmlElementView(viewType: viewType);
  }
}

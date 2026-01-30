import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/calc_3d_model.dart';

class Calc3DService {
  // ✅ store raw API JSON for React
  static String? lastRawResponse;

  static Future<Calc3DResult> calculate3D({
    required int vehicleId,
    required List<Map<String, dynamic>> boxes,
  }) async {
    final uri = Uri.parse(
      "https://uat.thefleetdestination.com/api/vehicle/calculate-3d",
    );

    final requestId = DateTime.now().microsecondsSinceEpoch.toString();

    // ✅ normalize quantity field
    final fixedBoxes = boxes
        .map(
          (b) => {
            "boxId": b["boxId"],
            "quantity": b["quantity"] ?? b["requestedQuantity"] ?? 1,
          },
        )
        .toList();

    final payload = {
      "vehicleId": vehicleId,
      "boxes": fixedBoxes,
    };

    print("✅ REQUEST ID: $requestId");
    print("✅ PAYLOAD SENT: ${jsonEncode(payload)}");

    final response = await http.post(
      uri,
      headers: {
        "Content-Type": "application/json",
        "Accept": "application/json",
      },
      body: jsonEncode(payload),
    );

    print("✅ RESPONSE FOR REQUEST ID $requestId:");
    print(response.body);

    if (response.statusCode != 200) {
      throw Exception(
        "calculate-3d failed: ${response.statusCode}\n${response.body}",
      );
    }

    // 🔥 SAVE RAW RESPONSE FOR REACT
    lastRawResponse = response.body;

    return Calc3DResult.fromJson(jsonDecode(response.body));
  }
}

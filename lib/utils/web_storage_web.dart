import 'dart:html' as html;

void saveBoxesToStorage(String jsonString) {
  html.window.localStorage["boxes_data"] = jsonString;
}

String? readBoxesFromStorage() {
  return html.window.localStorage["boxes_data"];
}

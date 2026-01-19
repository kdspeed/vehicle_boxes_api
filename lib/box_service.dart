import 'dart:convert';
import 'package:http/http.dart' as http;
import 'box_model.dart';

class BoxService {
  static const String apiUrl =
      "https://uat.thefleetdestination.com/api/vehicle/boxes";

  static Future<List<BoxModel>> fetchBoxes() async {
    final response = await http.get(Uri.parse(apiUrl));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);

      return data.map((item) => BoxModel.fromJson(item)).toList();
    } else {
      throw Exception("Failed to load boxes. Status: ${response.statusCode}");
    }
  }
}

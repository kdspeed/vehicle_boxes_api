class BoxModel {
  final int id;
  final String boxType;
  final int length;
  final int breadth;
  final int height;
  final int maxWeight;

  BoxModel({
    required this.id,
    required this.boxType,
    required this.length,
    required this.breadth,
    required this.height,
    required this.maxWeight,
  });

  factory BoxModel.fromJson(Map<String, dynamic> json) {
    int toInt(dynamic value) {
      if (value == null) return 0;
      if (value is int) return value;
      if (value is double) return value.toInt();
      if (value is num) return value.toInt();
      return int.tryParse(value.toString()) ?? 0;
    }

    return BoxModel(
      id: toInt(json['id']),
      boxType: json['boxType']?.toString() ?? '',
      length: toInt(json['length']),
      breadth: toInt(json['breadth']),
      height: toInt(json['height']),
      maxWeight: toInt(json['maxWeight']),
    );
  }

  // ✅ Step 2 addition                  changes the boxs into json format
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "boxType": boxType,
      "length": length,
      "breadth": breadth,
      "height": height,
      "maxWeight": maxWeight,
    };
  }
}

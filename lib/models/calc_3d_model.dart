class Calc3DResult {
  final int vehicleId;
  final String vehicleDimensions;
  final String totalCapacityVolume;
  final String totalCapacityWeight;

  final int totalBoxesFit;
  final String weightUsed;
  final String remainingWeight;

  final String volumeUsed;
  final String remainingVolume;

  final bool allBoxesFit;
  final String message;

  final List<BoxFitDetail> boxFitDetails;

  Calc3DResult({
    required this.vehicleId,
    required this.vehicleDimensions,
    required this.totalCapacityVolume,
    required this.totalCapacityWeight,
    required this.totalBoxesFit,
    required this.weightUsed,
    required this.remainingWeight,
    required this.volumeUsed,
    required this.remainingVolume,
    required this.allBoxesFit,
    required this.message,
    required this.boxFitDetails,
  });

  factory Calc3DResult.fromJson(Map<String, dynamic> json) {
    return Calc3DResult(
      vehicleId: (json['vehicleId'] ?? 0) as int,
      vehicleDimensions: json['vehicleDimensions']?.toString() ?? '',
      totalCapacityVolume: json['totalCapacityVolume']?.toString() ?? '',
      totalCapacityWeight: json['totalCapacityWeight']?.toString() ?? '',
      totalBoxesFit: (json['totalBoxesFit'] ?? 0) as int,
      weightUsed: json['weightUsed']?.toString() ?? '',
      remainingWeight: json['remainingWeight']?.toString() ?? '',
      volumeUsed: json['volumeUsed']?.toString() ?? '',
      remainingVolume: json['remainingVolume']?.toString() ?? '',
      allBoxesFit: (json['allBoxesFit'] ?? false) as bool,
      message: json['message']?.toString() ?? '',
      boxFitDetails: (json['boxFitDetails'] as List<dynamic>? ?? [])
          .map((e) => BoxFitDetail.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class BoxFitDetail {
  final int boxId;
  final String boxType;

  final int requestedQuantity;
  final int fittedQuantity;

  final String dimensions;

  final int maxBoxesPerLayer;
  final int actualLayersUsed;

  final String weightPerBox;
  final String totalWeightUsed;

  final String totalVolumeUsed;
  final String arrangement;

  BoxFitDetail({
    required this.boxId,
    required this.boxType,
    required this.requestedQuantity,
    required this.fittedQuantity,
    required this.dimensions,
    required this.maxBoxesPerLayer,
    required this.actualLayersUsed,
    required this.weightPerBox,
    required this.totalWeightUsed,
    required this.totalVolumeUsed,
    required this.arrangement,
  });

  factory BoxFitDetail.fromJson(Map<String, dynamic> json) {
    int toInt(dynamic v) {
      if (v == null) return 0;
      if (v is int) return v;
      if (v is double) return v.toInt();
      return int.tryParse(v.toString()) ?? 0;
    }

    return BoxFitDetail(
      boxId: toInt(json['boxId']),
      boxType: json['boxType']?.toString() ?? '',
      requestedQuantity: toInt(json['requestedQuantity']),
      fittedQuantity: toInt(json['fittedQuantity']),
      dimensions: json['dimensions']?.toString() ?? '',
      maxBoxesPerLayer: toInt(json['maxBoxesPerLayer']),
      actualLayersUsed: toInt(json['actualLayersUsed']),
      weightPerBox: json['weightPerBox']?.toString() ?? '',
      totalWeightUsed: json['totalWeightUsed']?.toString() ?? '',
      totalVolumeUsed: json['totalVolumeUsed']?.toString() ?? '',
      arrangement: json['arrangement']?.toString() ?? '',
    );
  }
  Map<String, dynamic> toJson() {
  return {
    "boxId": boxId,
    "boxType": boxType,
    "requestedQuantity": requestedQuantity,
    "fittedQuantity": fittedQuantity,
    "dimensions": dimensions,
    "maxBoxesPerLayer": maxBoxesPerLayer,
    "actualLayersUsed": actualLayersUsed,
    "weightPerBox": weightPerBox,
    "totalWeightUsed": totalWeightUsed,
    "totalVolumeUsed": totalVolumeUsed,
    "arrangement": arrangement,
  };
}

}


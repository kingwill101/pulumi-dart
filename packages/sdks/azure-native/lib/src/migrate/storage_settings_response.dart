// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Storage settings.
class const StorageSettingsResponse({
  /// Cost per gigabyte per month.
  required final pulumi.Input<double> costPerGbPerMonth,

  /// Maintenance cost percentage.
  required final pulumi.Input<double>
  maintainanceCostPercentageToAcquisitionCost,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'costPerGbPerMonth': costPerGbPerMonth,
      'maintainanceCostPercentageToAcquisitionCost':
          maintainanceCostPercentageToAcquisitionCost,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      costPerGbPerMonth: pulumi.decodeInput(
        map['costPerGbPerMonth'],
        pulumi.decodeNumber,
      ),
      maintainanceCostPercentageToAcquisitionCost: pulumi.decodeInput(
        map['maintainanceCostPercentageToAcquisitionCost'],
        pulumi.decodeNumber,
      ),
    );
  }
}

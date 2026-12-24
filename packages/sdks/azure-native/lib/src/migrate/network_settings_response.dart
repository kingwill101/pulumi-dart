// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Network settings.
class const NetworkSettingsResponse({
  /// Network hardware and software cost percentage.
  required final pulumi.Input<double> hardwareSoftwareCostPercentage,

  /// Network maintenance cost percentage.
  required final pulumi.Input<double> maintenanceCostPercentage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hardwareSoftwareCostPercentage': hardwareSoftwareCostPercentage,
      'maintenanceCostPercentage': maintenanceCostPercentage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hardwareSoftwareCostPercentage: pulumi.decodeInput(
        map['hardwareSoftwareCostPercentage'],
        pulumi.decodeNumber,
      ),
      maintenanceCostPercentage: pulumi.decodeInput(
        map['maintenanceCostPercentage'],
        pulumi.decodeNumber,
      ),
    );
  }
}

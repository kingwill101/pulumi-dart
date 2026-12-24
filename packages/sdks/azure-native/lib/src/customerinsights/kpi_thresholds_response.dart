// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the KPI Threshold limits.
class const KpiThresholdsResponse({
  /// Whether or not the KPI is an increasing KPI.
  required final pulumi.Input<bool> increasingKpi,

  /// The lower threshold limit.
  required final pulumi.Input<double> lowerLimit,

  /// The upper threshold limit.
  required final pulumi.Input<double> upperLimit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'increasingKpi': increasingKpi,
      'lowerLimit': lowerLimit,
      'upperLimit': upperLimit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      increasingKpi: pulumi.decodeInput(
        map['increasingKpi'],
        pulumi.decodeBool,
      ),
      lowerLimit: pulumi.decodeInput(map['lowerLimit'], pulumi.decodeNumber),
      upperLimit: pulumi.decodeInput(map['upperLimit'], pulumi.decodeNumber),
    );
  }
}

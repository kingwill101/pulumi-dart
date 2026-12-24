// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyTargetTrackingConfigurationPredefinedMetricSpecification({
  /// Metric type.
  required final pulumi.Input<String> predefinedMetricType,

  /// Identifies the resource associated with the metric type.
  final pulumi.Input<String?>? resourceLabel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'predefinedMetricType': predefinedMetricType,
      'resourceLabel': ?resourceLabel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      predefinedMetricType: pulumi.decodeInput(
        map['predefinedMetricType'],
        pulumi.decodeString,
      ),
      resourceLabel: pulumi.decodeOptionalInput(
        map['resourceLabel'],
        pulumi.decodeString,
      ),
    );
  }
}

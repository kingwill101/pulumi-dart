// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyPredictiveScalingPolicyConfigurationMetricSpecificationPredefinedScalingMetricSpecification({
  required final pulumi.Input<String> predefinedMetricType,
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

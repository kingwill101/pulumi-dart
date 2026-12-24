// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Labels that can be used to filter Apigee metrics.
class const GoogleCloudApigeeV1CanaryEvaluationMetricLabelsResponse({
  /// The environment ID associated with the metrics.
  required final pulumi.Input<String> env,

  /// The instance ID associated with the metrics. In Apigee Hybrid, the value is configured during installation.
  required final pulumi.Input<String> instanceId,

  /// The location associated with the metrics.
  required final pulumi.Input<String> location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'env': env,
      'instanceId': instanceId,
      'location': location,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      env: pulumi.decodeInput(map['env'], pulumi.decodeString),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
    );
  }
}

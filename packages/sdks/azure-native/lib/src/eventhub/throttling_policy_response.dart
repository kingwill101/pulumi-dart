// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of the throttling policy
class const ThrottlingPolicyResponse({
  /// Metric Id on which the throttle limit should be set, MetricId can be discovered by hovering over Metric in the Metrics section of Event Hub Namespace inside Azure Portal
  required final pulumi.Input<String> metricId,

  /// The Name of this policy
  required final pulumi.Input<String> name,

  /// The Threshold limit above which the application group will be throttled.Rate limit is always per second.
  required final pulumi.Input<double> rateLimitThreshold,

  /// Application Group Policy types
  /// Expected value is 'ThrottlingPolicy'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metricId': metricId,
      'name': name,
      'rateLimitThreshold': rateLimitThreshold,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metricId: pulumi.decodeInput(map['metricId'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      rateLimitThreshold: pulumi.decodeInput(
        map['rateLimitThreshold'],
        pulumi.decodeNumber,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

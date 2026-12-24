// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WebAclRuleVisibilityConfig({
  /// Whether to enable CloudWatch metrics.
  required final pulumi.Input<bool> cloudwatchMetricsEnabled,

  /// Name of the CloudWatch metric.
  required final pulumi.Input<String> metricName,

  /// Whether to store sampled requests.
  required final pulumi.Input<bool> sampledRequestsEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatchMetricsEnabled': cloudwatchMetricsEnabled,
      'metricName': metricName,
      'sampledRequestsEnabled': sampledRequestsEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatchMetricsEnabled: pulumi.decodeInput(
        map['cloudwatchMetricsEnabled'],
        pulumi.decodeBool,
      ),
      metricName: pulumi.decodeInput(map['metricName'], pulumi.decodeString),
      sampledRequestsEnabled: pulumi.decodeInput(
        map['sampledRequestsEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class AlertNotificationRuleTarget {
  /// ARN of the notification target. For `sns`, the ARN of an SNS topic. For `slack` and `pagerduty`, the ARN of a CloudWatch Omni integration.
  final pulumi.Input<String> arn;
  /// Map of additional target-specific metadata. Must contain at least one entry if set.
  final pulumi.Input<Map<String, String>?>? metadata;
  /// Type of the notification target. Valid values: `sns`, `slack`, `pagerduty`.
  final pulumi.Input<String> type;

  /// Creates a new [AlertNotificationRuleTarget].
  /// [arn] ARN of the notification target. For `sns`, the ARN of an SNS topic. For `slack` and `pagerduty`, the ARN of a CloudWatch Omni integration.
  /// [metadata] Map of additional target-specific metadata. Must contain at least one entry if set.
  /// [type] Type of the notification target. Valid values: `sns`, `slack`, `pagerduty`.
  const AlertNotificationRuleTarget({
    required this.arn,
    this.metadata,
    required this.type,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': arn,
      'metadata': ?metadata,
      'type': type,
    };
  }

  factory AlertNotificationRuleTarget.fromMap(Map<String, dynamic> map) {
    return AlertNotificationRuleTarget(
      arn: pulumi.Input.fromValue(map['arn'] as String),
      metadata: (() { final guardedValue = map['metadata']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as Map).cast<String, String>()); })(),
      type: pulumi.Input.fromValue(map['type'] as String),
    );
  }
}

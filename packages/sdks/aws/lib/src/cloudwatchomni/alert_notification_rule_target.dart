// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlertNotificationRuleTarget({
  /// ARN of the notification target. For `sns`, the ARN of an SNS topic. For `slack` and `pagerduty`, the ARN of a CloudWatch Omni integration.
  required final pulumi.Input<String> arn,

  /// Map of additional target-specific metadata. Must contain at least one entry if set.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// Type of the notification target. Valid values: `sns`, `slack`, `pagerduty`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'arn': arn, 'metadata': ?metadata, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

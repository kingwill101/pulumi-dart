// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BudgetManagementGroupNotification({
  /// Specifies a list of email addresses to send the budget notification to when the threshold is exceeded.
  required final pulumi.Input<List<String>> contactEmails,

  /// Should the notification be enabled? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// The comparison operator for the notification. Must be one of `EqualTo`, `GreaterThan`, or `GreaterThanOrEqualTo`.
  required final pulumi.Input<String> operator,

  /// Threshold value associated with a notification. Notification is sent when the cost exceeded the threshold. It is always percent and has to be between 0 and 1000.
  required final pulumi.Input<int> threshold,

  /// The type of threshold for the notification. This determines whether the notification is triggered by forecasted costs or actual costs. The allowed values are `Actual` and `Forecasted`. Default is `Actual`.
  final pulumi.Input<String?>? thresholdType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contactEmails': contactEmails,
      'enabled': ?enabled,
      'operator': operator,
      'threshold': threshold,
      'thresholdType': ?thresholdType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contactEmails: pulumi.decodeInput(
        map['contactEmails'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
      threshold: pulumi.decodeInput(map['threshold'], pulumi.decodeInt),
      thresholdType: pulumi.decodeOptionalInput(
        map['thresholdType'],
        pulumi.decodeString,
      ),
    );
  }
}

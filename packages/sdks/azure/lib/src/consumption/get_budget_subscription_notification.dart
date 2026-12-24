// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBudgetSubscriptionNotification({
  /// A list of email addresses to send the budget notification to when the threshold is exceeded.
  required final pulumi.Input<List<String>> contactEmails,

  /// A list of Action Group IDs to send the budget notification to when the threshold is exceeded.
  required final pulumi.Input<List<String>> contactGroups,

  /// A list of contact roles to send the budget notification to when the threshold is exceeded.
  required final pulumi.Input<List<String>> contactRoles,

  /// Whether the notification is enabled.
  required final pulumi.Input<bool> enabled,

  /// The operator to used for comparison.
  required final pulumi.Input<String> operator,

  /// Threshold value associated with the notification.
  required final pulumi.Input<int> threshold,
  required final pulumi.Input<String> thresholdType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contactEmails': contactEmails,
      'contactGroups': contactGroups,
      'contactRoles': contactRoles,
      'enabled': enabled,
      'operator': operator,
      'threshold': threshold,
      'thresholdType': thresholdType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contactEmails: pulumi.decodeInput(
        map['contactEmails'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      contactGroups: pulumi.decodeInput(
        map['contactGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      contactRoles: pulumi.decodeInput(
        map['contactRoles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
      threshold: pulumi.decodeInput(map['threshold'], pulumi.decodeInt),
      thresholdType: pulumi.decodeInput(
        map['thresholdType'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BudgetResourceGroupNotification({
  /// Specifies a list of email addresses to send the budget notification to when the threshold is exceeded.
  final pulumi.Input<List<String>?>? contactEmails,

  /// Specifies a list of Action Group IDs to send the budget notification to when the threshold is exceeded.
  final pulumi.Input<List<String>?>? contactGroups,

  /// Specifies a list of contact roles to send the budget notification to when the threshold is exceeded.
  final pulumi.Input<List<String>?>? contactRoles,

  /// Should the notification be enabled? Defaults to `true`.
  ///
  /// &gt; **Note:** A `notification` block cannot have all of `contactEmails`, `contactRoles`, and `contactGroups` empty. This means that at least one of the three must be specified.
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
      'contactEmails': ?contactEmails,
      'contactGroups': ?contactGroups,
      'contactRoles': ?contactRoles,
      'enabled': ?enabled,
      'operator': operator,
      'threshold': threshold,
      'thresholdType': ?thresholdType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contactEmails: pulumi.decodeOptionalInput(
        map['contactEmails'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      contactGroups: pulumi.decodeOptionalInput(
        map['contactGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      contactRoles: pulumi.decodeOptionalInput(
        map['contactRoles'],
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

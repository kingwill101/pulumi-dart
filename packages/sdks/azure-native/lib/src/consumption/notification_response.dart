// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The notification associated with a budget.
class NotificationResponse {
  /// Email addresses to send the budget notification to when the threshold is exceeded. Must have at least one contact email or contact group specified at the Subscription or Resource Group scopes. All other scopes must have at least one contact email specified.
  final pulumi.Input<List<String>> contactEmails;

  /// Action groups to send the budget notification to when the threshold is exceeded. Must be provided as a fully qualified Azure resource id. Only supported at Subscription or Resource Group scopes.
  final pulumi.Input<List<String>?>? contactGroups;

  /// Contact roles to send the budget notification to when the threshold is exceeded.
  final pulumi.Input<List<String>?>? contactRoles;

  /// The notification is enabled or not.
  final pulumi.Input<bool> enabled;

  /// Language in which the recipient will receive the notification
  final pulumi.Input<String?>? locale;

  /// The comparison operator.
  final pulumi.Input<String> operator;

  /// Threshold value associated with a notification. Notification is sent when the cost exceeded the threshold. It is always percent and has to be between 0 and 1000.
  final pulumi.Input<double> threshold;

  /// The type of threshold
  final pulumi.Input<String?>? thresholdType;

  /// Creates a new [NotificationResponse].
  /// [contactEmails] Email addresses to send the budget notification to when the threshold is exceeded. Must have at least one contact email or contact group specified at the Subscription or Resource Group scopes. All other scopes must have at least one contact email specified.
  /// [contactGroups] Action groups to send the budget notification to when the threshold is exceeded. Must be provided as a fully qualified Azure resource id. Only supported at Subscription or Resource Group scopes.
  /// [contactRoles] Contact roles to send the budget notification to when the threshold is exceeded.
  /// [enabled] The notification is enabled or not.
  /// [locale] Language in which the recipient will receive the notification
  /// [operator] The comparison operator.
  /// [threshold] Threshold value associated with a notification. Notification is sent when the cost exceeded the threshold. It is always percent and has to be between 0 and 1000.
  /// [thresholdType] The type of threshold
  new({
    required this.contactEmails,
    this.contactGroups,
    this.contactRoles,
    required this.enabled,
    this.locale,
    required this.operator,
    required this.threshold,
    pulumi.Input<String?>? thresholdType,
  }) : thresholdType = thresholdType ?? pulumi.Input.fromValue('Actual');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contactEmails': contactEmails,
      'contactGroups': ?contactGroups,
      'contactRoles': ?contactRoles,
      'enabled': enabled,
      'locale': ?locale,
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
      contactGroups: pulumi.decodeOptionalInput(
        map['contactGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      contactRoles: pulumi.decodeOptionalInput(
        map['contactRoles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      locale: pulumi.decodeOptionalInput(map['locale'], pulumi.decodeString),
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
      threshold: pulumi.decodeInput(map['threshold'], pulumi.decodeNumber),
      thresholdType: pulumi.decodeOptionalInput(
        map['thresholdType'],
        pulumi.decodeString,
      ),
    );
  }
}

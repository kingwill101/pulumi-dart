// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutoscaleSettingNotificationEmail({
  /// Specifies a list of custom email addresses to which the email notifications will be sent.
  final pulumi.Input<List<String>?>? customEmails,

  /// Should email notifications be sent to the subscription administrator? Defaults to `false`.
  final pulumi.Input<bool?>? sendToSubscriptionAdministrator,

  /// Should email notifications be sent to the subscription co-administrator? Defaults to `false`.
  final pulumi.Input<bool?>? sendToSubscriptionCoAdministrator,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customEmails': ?customEmails,
      'sendToSubscriptionAdministrator': ?sendToSubscriptionAdministrator,
      'sendToSubscriptionCoAdministrator': ?sendToSubscriptionCoAdministrator,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customEmails: pulumi.decodeOptionalInput(
        map['customEmails'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sendToSubscriptionAdministrator: pulumi.decodeOptionalInput(
        map['sendToSubscriptionAdministrator'],
        pulumi.decodeBool,
      ),
      sendToSubscriptionCoAdministrator: pulumi.decodeOptionalInput(
        map['sendToSubscriptionCoAdministrator'],
        pulumi.decodeBool,
      ),
    );
  }
}

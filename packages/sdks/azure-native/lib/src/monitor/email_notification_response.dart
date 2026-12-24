// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Email notification of an autoscale event.
class EmailNotificationResponse {
  /// the custom e-mails list. This value can be null or empty, in which case this attribute will be ignored.
  final pulumi.Input<List<String>?>? customEmails;

  /// a value indicating whether to send email to subscription administrator.
  final pulumi.Input<bool?>? sendToSubscriptionAdministrator;

  /// a value indicating whether to send email to subscription co-administrators.
  final pulumi.Input<bool?>? sendToSubscriptionCoAdministrators;

  /// Creates a new [EmailNotificationResponse].
  /// [customEmails] the custom e-mails list. This value can be null or empty, in which case this attribute will be ignored.
  /// [sendToSubscriptionAdministrator] a value indicating whether to send email to subscription administrator.
  /// [sendToSubscriptionCoAdministrators] a value indicating whether to send email to subscription co-administrators.
  new({
    this.customEmails,
    pulumi.Input<bool?>? sendToSubscriptionAdministrator,
    pulumi.Input<bool?>? sendToSubscriptionCoAdministrators,
  }) : sendToSubscriptionAdministrator =
           sendToSubscriptionAdministrator ?? pulumi.Input.fromValue(false),
       sendToSubscriptionCoAdministrators =
           sendToSubscriptionCoAdministrators ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customEmails': ?customEmails,
      'sendToSubscriptionAdministrator': ?sendToSubscriptionAdministrator,
      'sendToSubscriptionCoAdministrators': ?sendToSubscriptionCoAdministrators,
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
      sendToSubscriptionCoAdministrators: pulumi.decodeOptionalInput(
        map['sendToSubscriptionCoAdministrators'],
        pulumi.decodeBool,
      ),
    );
  }
}

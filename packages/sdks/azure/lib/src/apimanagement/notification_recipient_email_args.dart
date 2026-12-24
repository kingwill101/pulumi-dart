// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_notification_recipient_email_notification_recipient_email_args_doc}
/// The set of arguments for NotificationRecipientEmail.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_notification_recipient_email_notification_recipient_email_args_doc}
class const NotificationRecipientEmailArgs({
  /// The ID of the API Management Service from which to create this Notification Recipient Email. Changing this forces a new API Management Notification Recipient Email to be created.
  required final pulumi.Input<String> apiManagementId,

  /// The recipient email address. Changing this forces a new API Management Notification Recipient Email to be created.
  required final pulumi.Input<String> email,

  /// The Notification Name to be received. Changing this forces a new API Management Notification Recipient Email to be created. Possible values are `AccountClosedPublisher`, `BCC`, `NewApplicationNotificationMessage`, `NewIssuePublisherNotificationMessage`, `PurchasePublisherNotificationMessage`, `QuotaLimitApproachingPublisherNotificationMessage`, and `RequestPublisherNotificationMessage`.
  required final pulumi.Input<String> notificationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementId': apiManagementId,
      'email': email,
      'notificationType': notificationType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementId: pulumi.decodeInput(
        map['apiManagementId'],
        pulumi.decodeString,
      ),
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      notificationType: pulumi.decodeInput(
        map['notificationType'],
        pulumi.decodeString,
      ),
    );
  }
}

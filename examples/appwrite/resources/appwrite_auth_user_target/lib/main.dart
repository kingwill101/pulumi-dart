import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_auth_user_target/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteMessagingSubscriberStack extends pulumi.Stack {
  AppwriteMessagingSubscriberStack() {
    final config = pulumi.Config('appwrite');

    final jane = appwrite.AuthUser(
      'jane',
      args: appwrite.AuthUserArgs(
        name: "Jane Doe".output(),
        email: "jane@example.com".output(),
      ),
    );

    final janeAlerts = appwrite.AuthUserTarget(
      'jane_alerts',
      args: appwrite.AuthUserTargetArgs(
        userId: jane.authUserId,
        providerType: "email".output(),
        identifier: "jane.alerts@example.com".output(),
        name: "Alerts inbox".output(),
        providerId: config.require('smtpId').output(),
      ),
    );

    final janePhone = appwrite.AuthUserTarget(
      'jane_phone',
      args: appwrite.AuthUserTargetArgs(
        userId: jane.authUserId,
        providerType: "sms".output(),
        identifier: "+14155550100".output(),
      ),
    );

    final janeDevice = appwrite.AuthUserTarget(
      'jane_device',
      args: appwrite.AuthUserTargetArgs(
        userId: jane.authUserId,
        providerType: "push".output(),
        identifier: config.require('janeDeviceToken').output(),
        name: "Jane's phone".output(),
      ),
    );

    final incidents = appwrite.MessagingTopic(
      'incidents',
      args: appwrite.MessagingTopicArgs(name: "incidents".output()),
    );

    final janeAlertsMessagingSubscriber = appwrite.MessagingSubscriber(
      'jane_alerts',
      args: appwrite.MessagingSubscriberArgs(
        topicId: incidents.messagingTopicId,
        targetId: janeAlerts.authUserTargetId,
      ),
    );

    registerOutputs(<String, Object?>{
      'janeId': jane.authUserId,
      'janeAlertsId': janeAlerts.authUserTargetId,
      'janePhoneId': janePhone.authUserTargetId,
      'janeDeviceId': janeDevice.authUserTargetId,
      'incidentsId': incidents.messagingTopicId,
      'janeAlertsMessagingSubscriberId':
          janeAlertsMessagingSubscriber.messagingSubscriberId,
    });
  }
}

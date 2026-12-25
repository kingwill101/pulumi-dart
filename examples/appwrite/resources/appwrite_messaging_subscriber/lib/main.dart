import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_messaging_subscriber/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteMessagingSubscriberStack extends pulumi.Stack {
  AppwriteMessagingSubscriberStack() {
    final config = pulumi.Config('appwrite');

    final announcements = appwrite.MessagingTopic(
      'announcements',
      args: appwrite.MessagingTopicArgs(name: "announcements".output()),
    );

    final janeNewsletter = appwrite.AuthUserTarget(
      'jane_newsletter',
      args: appwrite.AuthUserTargetArgs(
        userId: config.require('janeId').output(),
        providerType: "email".output(),
        identifier: "jane.newsletter@example.com".output(),
      ),
    );

    final janeNewsletterMessagingSubscriber = appwrite.MessagingSubscriber(
      'jane_newsletter',
      args: appwrite.MessagingSubscriberArgs(
        topicId: announcements.messagingTopicId,
        targetId: janeNewsletter.authUserTargetId,
      ),
    );

    registerOutputs(<String, Object?>{
      'announcementsId': announcements.messagingTopicId,
      'janeNewsletterId': janeNewsletter.authUserTargetId,
      'janeNewsletterMessagingSubscriberId':
          janeNewsletterMessagingSubscriber.messagingSubscriberId,
    });
  }
}

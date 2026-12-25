import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_messaging_topic/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteMessagingTopicStack extends pulumi.Stack {
  AppwriteMessagingTopicStack() {
    final announcements = appwrite.MessagingTopic(
      'announcements',
      args: appwrite.MessagingTopicArgs(name: "announcements".output()),
    );

    final engineering = appwrite.AuthTeam(
      'engineering',
      args: appwrite.AuthTeamArgs(name: "engineering".output()),
    );

    final engineeringAlerts = appwrite.MessagingTopic(
      'engineering_alerts',
      args: appwrite.MessagingTopicArgs(
        name: "engineering-alerts".output(),
        subscribes: pulumi.Output.all([
          engineering.authTeamId.apply((value) => 'team:${value}'),
        ]).apply((values) => values),
      ),
    );

    registerOutputs(<String, Object?>{
      'announcementsId': announcements.messagingTopicId,
      'engineeringId': engineering.authTeamId,
      'engineeringAlertsId': engineeringAlerts.messagingTopicId,
    });
  }
}

import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `data-sources/appwrite_messaging_topic/data-source.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteMessagingTopicDataStack extends pulumi.Stack {
  AppwriteMessagingTopicDataStack() {
    final notifications = appwrite.getMessagingTopicOutput(
      appwrite.GetMessagingTopicArgs(id: "notifications".output()),
    );

    registerOutputs(<String, Object?>{
      'topic_name': notifications.apply((r) => r.name),
    });
  }
}

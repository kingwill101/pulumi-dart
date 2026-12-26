import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `data-sources/appwrite_webhook/data-source.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteWebhookDataStack extends pulumi.Stack {
  AppwriteWebhookDataStack() {
    final slack = appwrite.getWebhookOutput(
      appwrite.GetWebhookArgs(id: "64f2cd7e27bda9f23ab6".output()),
    );

    registerOutputs(<String, Object?>{
      'webhook_url': slack.apply((r) => r.url),
    });
  }
}

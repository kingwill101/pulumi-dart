import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_webhook/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteWebhookStack extends pulumi.Stack {
  AppwriteWebhookStack() {
    final config = pulumi.Config('appwrite');

    final orderCreated = appwrite.Webhook(
      'order_created',
      args: appwrite.WebhookArgs(
        name: "order created".output(),
        url: "https://api.example.com/webhooks/orders".output(),
        events: ["databases.*.collections.*.documents.*.create"].output(),
      ),
    );

    final userEvents = appwrite.Webhook(
      'user_events',
      args: appwrite.WebhookArgs(
        name: "user events".output(),
        url: "https://api.example.com/webhooks/users".output(),
        events: ["users.*.create", "users.*.update", "users.*.delete"].output(),
        tls: true.output(),
      ),
    );

    final authenticated = appwrite.Webhook(
      'authenticated',
      args: appwrite.WebhookArgs(
        name: "authenticated webhook".output(),
        url: "https://api.example.com/webhooks/secure".output(),
        events: ["databases.*.collections.*.documents.*.create"].output(),
        authUsername: "webhook".output(),
        authPassword: config.require('webhookPassword').output(),
        tls: true.output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'orderCreatedId': orderCreated.webhookId,
      'userEventsId': userEvents.webhookId,
      'authenticatedId': authenticated.webhookId,
    });
  }
}

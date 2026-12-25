import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_project_smtp/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteProjectSmtpStack extends pulumi.Stack {
  AppwriteProjectSmtpStack() {
    final config = pulumi.Config('appwrite');

    final example = appwrite.ProjectSmtp(
      'example',
      args: appwrite.ProjectSmtpArgs(
        host: "smtp.example.com".output(),
        port: 587.output(),
        secure: "tls".output(),
        username: "apikey".output(),
        passwordWo: config.require('smtpPassword').output(),
        passwordWoVersion: 1.output(),
        senderEmail: "noreply@example.com".output(),
        senderName: "Example".output(),
        replyToEmail: "support@example.com".output(),
      ),
    );

    registerOutputs(<String, Object?>{'exampleId': example.projectId});
  }
}

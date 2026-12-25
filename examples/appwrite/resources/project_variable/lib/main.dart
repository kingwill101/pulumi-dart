import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_project_variable/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteProjectVariableStack extends pulumi.Stack {
  AppwriteProjectVariableStack() {
    final config = pulumi.Config('appwrite');

    final apiUrl = appwrite.ProjectVariable(
      'api_url',
      args: appwrite.ProjectVariableArgs(
        key: "API_URL".output(),
        value: "https://api.example.com".output(),
        secret: false.output(),
      ),
    );

    final stripeKey = appwrite.ProjectVariable(
      'stripe_key',
      args: appwrite.ProjectVariableArgs(
        key: "STRIPE_SECRET_KEY".output(),
        valueWo: config.require('stripeSecretKey').output(),
        valueWoVersion: 1.output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'apiUrlId': apiUrl.projectId,
      'stripeKeyId': stripeKey.projectId,
    });
  }
}

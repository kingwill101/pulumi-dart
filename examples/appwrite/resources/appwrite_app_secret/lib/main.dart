import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_app_secret/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteFunctionVariableStack extends pulumi.Stack {
  AppwriteFunctionVariableStack() {
    final dashboard = appwrite.App(
      'dashboard',
      args: appwrite.AppArgs(
        name: "Dashboard".output(),
        redirectUris: ["https://dashboard.example.com/oauth/callback"].output(),
      ),
    );

    final dashboardAppSecret = appwrite.AppSecret(
      'dashboard',
      args: appwrite.AppSecretArgs(appId: dashboard.appId),
    );

    final clientSecret = appwrite.FunctionVariable(
      'client_secret',
      args: appwrite.FunctionVariableArgs(
        functionId: "dashboard-backend".output(),
        key: "OAUTH_CLIENT_SECRET".output(),
        value: dashboardAppSecret.secret,
        secret: true.output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'dashboardId': dashboard.appId,
      'dashboardAppSecretId': dashboardAppSecret.appId,
      'clientSecretId': clientSecret.projectId,
    });
  }
}

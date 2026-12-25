import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_app_key/resource.tf` in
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

    final dashboardAppKey = appwrite.AppKey(
      'dashboard',
      args: appwrite.AppKeyArgs(appId: dashboard.appId),
    );

    final appKey = appwrite.FunctionVariable(
      'app_key',
      args: appwrite.FunctionVariableArgs(
        functionId: "dashboard-backend".output(),
        key: "APPWRITE_APP_KEY".output(),
        value: dashboardAppKey.secret,
        secret: true.output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'dashboardId': dashboard.appId,
      'dashboardAppKeyId': dashboardAppKey.appId,
      'appKeyId': appKey.projectId,
    });
  }
}

import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_app/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteAppStack extends pulumi.Stack {
  AppwriteAppStack() {
    final integrations = appwrite.AuthTeam(
      'integrations',
      args: appwrite.AuthTeamArgs(name: "Integrations".output()),
    );

    final dashboard = appwrite.App(
      'dashboard',
      args: appwrite.AppArgs(
        appId: "dashboard".output(),
        name: "Dashboard".output(),
        redirectUris: ["https://dashboard.example.com/oauth/callback"].output(),
        description: "Reads your projects to build reports.".output(),
        clientUri: "https://dashboard.example.com".output(),
        privacyPolicyUrl: "https://dashboard.example.com/privacy".output(),
        contacts: ["security@example.com"].output(),
        labels: ["internal"].output(),
        teamId: integrations.authTeamId,
      ),
    );

    final mobile = appwrite.App(
      'mobile',
      args: appwrite.AppArgs(
        name: "Mobile".output(),
        type: "public".output(),
        redirectUris: ["com.example.mobile:/oauth"].output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'integrationsId': integrations.authTeamId,
      'dashboardId': dashboard.appId,
      'mobileId': mobile.appId,
    });
  }
}

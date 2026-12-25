import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_site_variable/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteSiteVariableStack extends pulumi.Stack {
  AppwriteSiteVariableStack() {
    final config = pulumi.Config('appwrite');

    final apiUrl = appwrite.SiteVariable(
      'api_url',
      args: appwrite.SiteVariableArgs(
        siteId: config.require('dashboardId').output(),
        key: "NEXT_PUBLIC_API_URL".output(),
        value: "https://api.example.com".output(),
      ),
    );

    final secretKey = appwrite.SiteVariable(
      'secret_key',
      args: appwrite.SiteVariableArgs(
        siteId: config.require('dashboardId').output(),
        key: "SECRET_KEY".output(),
        value: config.require('secretKey').output(),
        secret: true.output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'apiUrlId': apiUrl.siteId,
      'secretKeyId': secretKey.siteId,
    });
  }
}

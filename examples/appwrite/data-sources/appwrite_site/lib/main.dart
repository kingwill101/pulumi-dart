import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `data-sources/appwrite_site/data-source.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteSiteDataStack extends pulumi.Stack {
  AppwriteSiteDataStack() {
    final landing = appwrite.getSiteOutput(
      appwrite.GetSiteArgs(id: "64f2cd7e27bda9f23ab6".output()),
    );

    registerOutputs(<String, Object?>{
      'site_framework': landing.apply((r) => r.framework),
    });
  }
}

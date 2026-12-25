import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `data-sources/appwrite_analytics_property/data-source.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteAnalyticsPropertyDataStack extends pulumi.Stack {
  AppwriteAnalyticsPropertyDataStack() {
    final website = appwrite.getAnalyticsPropertyOutput(
      appwrite.GetAnalyticsPropertyArgs(id: "website".output()),
    );

    registerOutputs(<String, Object?>{
      'website_analytics_origins': website.apply((r) => r.allowedOrigins),
    });
  }
}

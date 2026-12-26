import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_analytics_property/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteAnalyticsPropertyStack extends pulumi.Stack {
  AppwriteAnalyticsPropertyStack() {
    final website = appwrite.AnalyticsProperty(
      'website',
      args: appwrite.AnalyticsPropertyArgs(
        name: "Website".output(),
        domain: "example.com".output(),
        allowedOrigins: ["https://example.com"].output(),
      ),
    );

    final app = appwrite.AnalyticsProperty(
      'app',
      args: appwrite.AnalyticsPropertyArgs(
        analyticsPropertyId: "app".output(),
        name: "Mobile app".output(),
        type: "mobile".output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'websiteId': website.analyticsPropertyId,
      'appId': app.analyticsPropertyId,
    });
  }
}

import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_analytics_annotation/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteAnalyticsAnnotationStack extends pulumi.Stack {
  AppwriteAnalyticsAnnotationStack() {
    final website = appwrite.AnalyticsProperty(
      'website',
      args: appwrite.AnalyticsPropertyArgs(
        name: "Website".output(),
        domain: "example.com".output(),
      ),
    );

    final pricingLaunch = appwrite.AnalyticsAnnotation(
      'pricing_launch',
      args: appwrite.AnalyticsAnnotationArgs(
        analyticsAnnotationId: "pricing-launch".output(),
        propertyId: website.analyticsPropertyId,
        date: "2026-11-01T10:00:00Z".output(),
        content: "Launched the new pricing page".output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'websiteId': website.analyticsPropertyId,
      'pricingLaunchId': pricingLaunch.analyticsAnnotationId,
    });
  }
}

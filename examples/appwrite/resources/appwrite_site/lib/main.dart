import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_site/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteSiteStack extends pulumi.Stack {
  AppwriteSiteStack() {
    final landingPage = appwrite.Site(
      'landing_page',
      args: appwrite.SiteArgs(
        name: "landing-page".output(),
        framework: "other".output(),
        buildRuntime: "node-22".output(),
      ),
    );

    final dashboard = appwrite.Site(
      'dashboard',
      args: appwrite.SiteArgs(
        name: "dashboard".output(),
        framework: "nextjs".output(),
        buildRuntime: "node-22".output(),
        installCommand: "npm install".output(),
        buildCommand: "npm run build".output(),
      ),
    );

    final docs = appwrite.Site(
      'docs',
      args: appwrite.SiteArgs(
        name: "docs".output(),
        framework: "astro".output(),
        buildRuntime: "node-22".output(),
        installCommand: "npm install".output(),
        buildCommand: "npm run build".output(),
        outputDirectory: "dist".output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'landingPageId': landingPage.siteId,
      'dashboardId': dashboard.siteId,
      'docsId': docs.siteId,
    });
  }
}

import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `data-sources/appwrite_project/data-source.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteProjectDataStack extends pulumi.Stack {
  AppwriteProjectDataStack() {
    final production = appwrite.getProjectOutput(
      appwrite.GetProjectArgs(id: "production".output()),
    );

    registerOutputs(<String, Object?>{
      'production_region': production.apply((r) => r.region),
    });
  }
}

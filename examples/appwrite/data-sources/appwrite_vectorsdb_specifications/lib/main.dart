import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `data-sources/appwrite_vectorsdb_specifications/data-source.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteVectorsdbSpecificationsDataStack extends pulumi.Stack {
  AppwriteVectorsdbSpecificationsDataStack() {
    final available = appwrite.getVectorsdbSpecificationsOutput(
      appwrite.GetVectorsdbSpecificationsArgs(),
    );

    registerOutputs(<String, Object?>{
      'specifications': available.apply((r) => r.specifications),
    });
  }
}

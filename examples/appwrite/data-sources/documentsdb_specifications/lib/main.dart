import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `data-sources/appwrite_documentsdb_specifications/data-source.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteDocumentsdbSpecificationsDataStack extends pulumi.Stack {
  AppwriteDocumentsdbSpecificationsDataStack() {
    final available = appwrite.getDocumentsdbSpecificationsOutput(
      appwrite.GetDocumentsdbSpecificationsArgs(),
    );

    registerOutputs(<String, Object?>{
      'specifications': available.apply((r) => r.specifications),
    });
  }
}

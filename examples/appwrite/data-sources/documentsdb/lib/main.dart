import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `data-sources/appwrite_documentsdb/data-source.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteDocumentsdbDataStack extends pulumi.Stack {
  AppwriteDocumentsdbDataStack() {
    final main = appwrite.getDocumentsdbOutput(
      appwrite.GetDocumentsdbArgs(id: "main".output()),
    );

    registerOutputs(<String, Object?>{
      'database_name': main.apply((r) => r.name),
      'backing_engine': main.apply((r) => r.engine),
    });
  }
}

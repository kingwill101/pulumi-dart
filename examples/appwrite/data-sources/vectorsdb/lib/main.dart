import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `data-sources/appwrite_vectorsdb/data-source.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteVectorsdbDataStack extends pulumi.Stack {
  AppwriteVectorsdbDataStack() {
    final main = appwrite.getVectorsdbOutput(
      appwrite.GetVectorsdbArgs(id: "embeddings".output()),
    );

    registerOutputs(<String, Object?>{
      'database_name': main.apply((r) => r.name),
    });
  }
}

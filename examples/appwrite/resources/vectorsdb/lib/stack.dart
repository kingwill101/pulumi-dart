import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_vectorsdb/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteVectorsdbStack extends pulumi.Stack {
  AppwriteVectorsdbStack() {
    final main = appwrite.Vectorsdb(
      'main',
      args: appwrite.VectorsdbArgs(name: "embeddings".output()),
    );

    registerOutputs(<String, Object?>{'mainId': main.vectorsdbId});
  }
}

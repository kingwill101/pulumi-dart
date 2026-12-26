import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `data-sources/appwrite_postgresql_extensions/data-source.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwritePostgresqlExtensionsDataStack extends pulumi.Stack {
  AppwritePostgresqlExtensionsDataStack() {
    final main = appwrite.getPostgresqlExtensionsOutput(
      appwrite.GetPostgresqlExtensionsArgs(databaseId: "main".output()),
    );

    registerOutputs(<String, Object?>{
      'installed_extensions': main.apply((r) => r.installeds),
      'metadatas': main.apply((r) => r.metadatas),
    });
  }
}

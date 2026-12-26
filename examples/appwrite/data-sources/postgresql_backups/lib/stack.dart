import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `data-sources/appwrite_postgresql_backups/data-source.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwritePostgresqlBackupsDataStack extends pulumi.Stack {
  AppwritePostgresqlBackupsDataStack() {
    final main = appwrite.getPostgresqlBackupsOutput(
      appwrite.GetPostgresqlBackupsArgs(
        databaseId: "main".output(),
        queries: [
          "equal(\"status\", \"completed\")",
          "orderDesc(\"\$createdAt\")",
          "limit(10)",
        ].output(),
      ),
    );

    registerOutputs(<String, Object?>{'backups': main.apply((r) => r.backups)});
  }
}

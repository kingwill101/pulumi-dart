import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `data-sources/appwrite_postgresql_databases/data-source.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwritePostgresqlDatabasesDataStack extends pulumi.Stack {
  AppwritePostgresqlDatabasesDataStack() {
    final all = appwrite.getPostgresqlDatabasesOutput(
      appwrite.GetPostgresqlDatabasesArgs(),
    );

    final ready = appwrite.getPostgresqlDatabasesOutput(
      appwrite.GetPostgresqlDatabasesArgs(
        queries: [
          "equal(\"status\", \"ready\")",
          "orderDesc(\"\$createdAt\")",
        ].output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'databases': all.apply((r) => r.databases),
      'readyDatabases': ready.apply((r) => r.databases),
    });
  }
}

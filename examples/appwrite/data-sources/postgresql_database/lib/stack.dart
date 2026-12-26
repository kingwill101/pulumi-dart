import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `data-sources/appwrite_postgresql_database/data-source.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwritePostgresqlDatabaseDataStack extends pulumi.Stack {
  AppwritePostgresqlDatabaseDataStack() {
    final main = appwrite.getPostgresqlDatabaseOutput(
      appwrite.GetPostgresqlDatabaseArgs(id: "main".output()),
    );

    registerOutputs(<String, Object?>{
      'database_host': main.apply((r) => r.hostname),
      'database_connection_string': main.apply((r) => r.connectionString),
    });
  }
}

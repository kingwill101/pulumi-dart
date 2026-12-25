import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_postgresql_extension/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwritePostgresqlExtensionsStack extends pulumi.Stack {
  AppwritePostgresqlExtensionsStack() {
    final main = appwrite.PostgresqlDatabase(
      'main',
      args: appwrite.PostgresqlDatabaseArgs(
        name: "main".output(),
        specification: "s-1vcpu-1gb".output(),
      ),
    );

    final postgis = appwrite.PostgresqlExtension(
      'postgis',
      args: appwrite.PostgresqlExtensionArgs(
        databaseId: main.postgresqlDatabaseId,
        name: "postgis".output(),
      ),
    );

    final pgTrgm = appwrite.PostgresqlExtension(
      'pg_trgm',
      args: appwrite.PostgresqlExtensionArgs(
        databaseId: main.postgresqlDatabaseId,
        name: "pg_trgm".output(),
      ),
    );

    final mainPostgresqlExtensions = appwrite.getPostgresqlExtensionsOutput(
      appwrite.GetPostgresqlExtensionsArgs(
        databaseId: main.postgresqlDatabaseId,
      ),
    );

    registerOutputs(<String, Object?>{
      'mainId': main.postgresqlDatabaseId,
      'postgisId': postgis.projectId,
      'pgTrgmId': pgTrgm.projectId,
      'available_extensions': mainPostgresqlExtensions.apply(
        (r) => r.availables,
      ),
    });
  }
}

import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `data-sources/appwrite_postgresql_database_status/data-source.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwritePostgresqlDatabaseStatusDataStack extends pulumi.Stack {
  AppwritePostgresqlDatabaseStatusDataStack() {
    final main = appwrite.getPostgresqlDatabaseStatusOutput(
      appwrite.GetPostgresqlDatabaseStatusArgs(databaseId: "main".output()),
    );

    registerOutputs(<String, Object?>{
      'healthy': main.apply((r) => r.health),
      'connectionsCurrent': main.apply((r) => r.connectionsCurrent),
      'connectionsMax': main.apply((r) => r.connectionsMax),
      'replicas': main.apply((r) => r.replicas),
    });
  }
}

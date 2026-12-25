import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_postgresql_pooler/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwritePostgresqlPoolerStack extends pulumi.Stack {
  AppwritePostgresqlPoolerStack() {
    final main = appwrite.PostgresqlDatabase(
      'main',
      args: appwrite.PostgresqlDatabaseArgs(
        name: "main".output(),
        specification: "s-2vcpu-4gb".output(),
        replicas: 1.output(),
      ),
    );

    final mainPostgresqlPooler = appwrite.PostgresqlPooler(
      'main',
      args: appwrite.PostgresqlPoolerArgs(
        databaseId: main.postgresqlDatabaseId,
        mode: "transaction".output(),
        defaultPoolSize: 25.output(),
        readWriteSplitting: true.output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'mainId': main.postgresqlDatabaseId,
      'mainPostgresqlPoolerId': mainPostgresqlPooler.projectId,
    });
  }
}

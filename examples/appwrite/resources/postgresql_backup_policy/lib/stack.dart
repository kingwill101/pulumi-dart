import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_postgresql_backup_policy/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwritePostgresqlBackupPolicyStack extends pulumi.Stack {
  AppwritePostgresqlBackupPolicyStack() {
    final main = appwrite.PostgresqlDatabase(
      'main',
      args: appwrite.PostgresqlDatabaseArgs(
        name: "main".output(),
        specification: "s-1vcpu-1gb".output(),
      ),
    );

    final nightly = appwrite.PostgresqlBackupPolicy(
      'nightly',
      args: appwrite.PostgresqlBackupPolicyArgs(
        databaseId: main.postgresqlDatabaseId,
        name: "nightly".output(),
        schedule: "0 3 * * *".output(),
        retention: 7.output(),
        type: "full".output(),
      ),
    );

    final incremental = appwrite.PostgresqlBackupPolicy(
      'incremental',
      args: appwrite.PostgresqlBackupPolicyArgs(
        databaseId: main.postgresqlDatabaseId,
        name: "six-hourly".output(),
        schedule: "0 */6 * * *".output(),
        retention: 3.output(),
        type: "incremental".output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'mainId': main.postgresqlDatabaseId,
      'nightlyId': nightly.postgresqlBackupPolicyId,
      'incrementalId': incremental.postgresqlBackupPolicyId,
    });
  }
}

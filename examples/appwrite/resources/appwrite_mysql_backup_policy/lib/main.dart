import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_mysql_backup_policy/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteMysqlBackupPolicyStack extends pulumi.Stack {
  AppwriteMysqlBackupPolicyStack() {
    final main = appwrite.MysqlDatabase(
      'main',
      args: appwrite.MysqlDatabaseArgs(
        name: "main".output(),
        specification: "s-1vcpu-1gb".output(),
      ),
    );

    final nightly = appwrite.MysqlBackupPolicy(
      'nightly',
      args: appwrite.MysqlBackupPolicyArgs(
        databaseId: main.mysqlDatabaseId,
        name: "nightly".output(),
        schedule: "0 3 * * *".output(),
        retention: 7.output(),
        type: "full".output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'mainId': main.mysqlDatabaseId,
      'nightlyId': nightly.mysqlBackupPolicyId,
    });
  }
}

import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_backup_policy/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteBackupPolicyStack extends pulumi.Stack {
  AppwriteBackupPolicyStack() {
    final daily = appwrite.BackupPolicy(
      'daily',
      args: appwrite.BackupPolicyArgs(
        name: "daily database backup".output(),
        services: ["databases"].output(),
        retention: 7.output(),
        schedule: "0 2 * * *".output(),
      ),
    );

    final main = appwrite.Tablesdb(
      'main',
      args: appwrite.TablesdbArgs(name: "main".output()),
    );

    final production = appwrite.BackupPolicy(
      'production',
      args: appwrite.BackupPolicyArgs(
        name: "production database backup".output(),
        services: ["databases"].output(),
        resourceId: main.tablesdbId,
        retention: 14.output(),
        schedule: "0 */6 * * *".output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'dailyId': daily.backupPolicyId,
      'mainId': main.tablesdbId,
      'productionId': production.backupPolicyId,
    });
  }
}

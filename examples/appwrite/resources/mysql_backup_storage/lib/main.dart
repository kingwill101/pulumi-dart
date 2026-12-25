import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_mysql_backup_storage/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteMysqlBackupStorageStack extends pulumi.Stack {
  AppwriteMysqlBackupStorageStack() {
    final config = pulumi.Config('appwrite');

    final main = appwrite.MysqlDatabase(
      'main',
      args: appwrite.MysqlDatabaseArgs(
        name: "main".output(),
        specification: "s-1vcpu-1gb".output(),
      ),
    );

    final offsite = appwrite.MysqlBackupStorage(
      'offsite',
      args: appwrite.MysqlBackupStorageArgs(
        databaseId: main.mysqlDatabaseId,
        storageProvider: "s3".output(),
        bucket: "acme-database-backups".output(),
        region: "eu-west-1".output(),
        prefix: "mysql/main".output(),
        accessKey: config.require('backupAccessKey').output(),
        secretKey: config.require('backupSecretKey').output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'mainId': main.mysqlDatabaseId,
      'offsiteId': offsite.projectId,
    });
  }
}

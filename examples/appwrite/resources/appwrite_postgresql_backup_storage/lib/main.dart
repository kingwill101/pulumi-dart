import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_postgresql_backup_storage/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwritePostgresqlBackupStorageStack extends pulumi.Stack {
  AppwritePostgresqlBackupStorageStack() {
    final config = pulumi.Config('appwrite');

    final main = appwrite.PostgresqlDatabase(
      'main',
      args: appwrite.PostgresqlDatabaseArgs(
        name: "main".output(),
        specification: "s-1vcpu-1gb".output(),
      ),
    );

    final offsite = appwrite.PostgresqlBackupStorage(
      'offsite',
      args: appwrite.PostgresqlBackupStorageArgs(
        databaseId: main.postgresqlDatabaseId,
        storageProvider: "s3".output(),
        bucket: "acme-database-backups".output(),
        region: "eu-west-1".output(),
        prefix: "postgresql/main".output(),
        accessKey: config.require('backupAccessKey').output(),
        secretKey: config.require('backupSecretKey').output(),
      ),
    );

    final r2 = appwrite.PostgresqlBackupStorage(
      'r2',
      args: appwrite.PostgresqlBackupStorageArgs(
        databaseId: main.postgresqlDatabaseId,
        storageProvider: "s3".output(),
        bucket: "acme-backups".output(),
        endpoint: "https://<account-id>.r2.cloudflarestorage.com".output(),
        accessKey: config.require('r2AccessKey').output(),
        secretKey: config.require('r2SecretKey').output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'mainId': main.postgresqlDatabaseId,
      'offsiteId': offsite.projectId,
      'r2Id': r2.projectId,
    });
  }
}

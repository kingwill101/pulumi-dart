import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_mongo_backup_storage/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteMongoBackupStorageStack extends pulumi.Stack {
  AppwriteMongoBackupStorageStack() {
    final config = pulumi.Config('appwrite');

    final main = appwrite.MongoDatabase(
      'main',
      args: appwrite.MongoDatabaseArgs(
        name: "main".output(),
        specification: "s-1vcpu-1gb".output(),
      ),
    );

    final offsite = appwrite.MongoBackupStorage(
      'offsite',
      args: appwrite.MongoBackupStorageArgs(
        databaseId: main.mongoDatabaseId,
        storageProvider: "s3".output(),
        bucket: "acme-database-backups".output(),
        region: "eu-west-1".output(),
        prefix: "mongo/main".output(),
        accessKey: config.require('backupAccessKey').output(),
        secretKey: config.require('backupSecretKey').output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'mainId': main.mongoDatabaseId,
      'offsiteId': offsite.projectId,
    });
  }
}

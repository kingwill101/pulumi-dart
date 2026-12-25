import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_mongo_backup_policy/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteMongoBackupPolicyStack extends pulumi.Stack {
  AppwriteMongoBackupPolicyStack() {
    final main = appwrite.MongoDatabase(
      'main',
      args: appwrite.MongoDatabaseArgs(
        name: "main".output(),
        specification: "s-1vcpu-1gb".output(),
      ),
    );

    final nightly = appwrite.MongoBackupPolicy(
      'nightly',
      args: appwrite.MongoBackupPolicyArgs(
        databaseId: main.mongoDatabaseId,
        name: "nightly".output(),
        schedule: "0 3 * * *".output(),
        retention: 7.output(),
        type: "full".output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'mainId': main.mongoDatabaseId,
      'nightlyId': nightly.mongoBackupPolicyId,
    });
  }
}

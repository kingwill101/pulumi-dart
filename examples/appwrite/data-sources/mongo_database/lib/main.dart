import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `data-sources/appwrite_mongo_database/data-source.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteMongoDatabaseDataStack extends pulumi.Stack {
  AppwriteMongoDatabaseDataStack() {
    final main = appwrite.getMongoDatabaseOutput(
      appwrite.GetMongoDatabaseArgs(id: "main".output()),
    );

    registerOutputs(<String, Object?>{
      'database_host': main.apply((r) => r.hostname),
    });
  }
}

import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `data-sources/appwrite_mongo_database_status/data-source.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteMongoDatabaseStatusDataStack extends pulumi.Stack {
  AppwriteMongoDatabaseStatusDataStack() {
    final main = appwrite.getMongoDatabaseStatusOutput(
      appwrite.GetMongoDatabaseStatusArgs(databaseId: "main".output()),
    );

    registerOutputs(<String, Object?>{'health': main.apply((r) => r.health)});
  }
}

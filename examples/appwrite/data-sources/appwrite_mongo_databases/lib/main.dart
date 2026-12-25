import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `data-sources/appwrite_mongo_databases/data-source.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteMongoDatabasesDataStack extends pulumi.Stack {
  AppwriteMongoDatabasesDataStack() {
    final all = appwrite.getMongoDatabasesOutput(
      appwrite.GetMongoDatabasesArgs(),
    );

    final ready = appwrite.getMongoDatabasesOutput(
      appwrite.GetMongoDatabasesArgs(
        queries: ["equal(\"status\", \"ready\")"].output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'databases': all.apply((r) => r.databases),
      'readyDatabases': ready.apply((r) => r.databases),
    });
  }
}

import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `data-sources/appwrite_mongo_backups/data-source.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteMongoBackupsDataStack extends pulumi.Stack {
  AppwriteMongoBackupsDataStack() {
    final main = appwrite.getMongoBackupsOutput(
      appwrite.GetMongoBackupsArgs(
        databaseId: "main".output(),
        queries: [
          "equal(\"status\", \"completed\")",
          "orderDesc(\"\$createdAt\")",
        ].output(),
      ),
    );

    registerOutputs(<String, Object?>{'backups': main.apply((r) => r.backups)});
  }
}

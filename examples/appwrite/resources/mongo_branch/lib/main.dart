import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_mongo_branch/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteMongoBranchStack extends pulumi.Stack {
  AppwriteMongoBranchStack() {
    final main = appwrite.MongoDatabase(
      'main',
      args: appwrite.MongoDatabaseArgs(
        name: "main".output(),
        specification: "s-1vcpu-1gb".output(),
      ),
    );

    final preview = appwrite.MongoBranch(
      'preview',
      args: appwrite.MongoBranchArgs(
        databaseId: main.mongoDatabaseId,
        branchId: "preview".output(),
      ),
    );

    final ephemeral = appwrite.MongoBranch(
      'ephemeral',
      args: appwrite.MongoBranchArgs(
        databaseId: main.mongoDatabaseId,
        branchId: "ci-run".output(),
        ttl: 3600.output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'mainId': main.mongoDatabaseId,
      'previewId': preview.branchId,
      'ephemeralId': ephemeral.branchId,
    });
  }
}

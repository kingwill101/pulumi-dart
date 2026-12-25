import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_mysql_branch/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteMysqlBranchStack extends pulumi.Stack {
  AppwriteMysqlBranchStack() {
    final main = appwrite.MysqlDatabase(
      'main',
      args: appwrite.MysqlDatabaseArgs(
        name: "main".output(),
        specification: "s-1vcpu-1gb".output(),
      ),
    );

    final preview = appwrite.MysqlBranch(
      'preview',
      args: appwrite.MysqlBranchArgs(
        databaseId: main.mysqlDatabaseId,
        branchId: "preview".output(),
      ),
    );

    final ephemeral = appwrite.MysqlBranch(
      'ephemeral',
      args: appwrite.MysqlBranchArgs(
        databaseId: main.mysqlDatabaseId,
        branchId: "ci-run".output(),
        ttl: 3600.output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'mainId': main.mysqlDatabaseId,
      'previewId': preview.branchId,
      'ephemeralId': ephemeral.branchId,
    });
  }
}

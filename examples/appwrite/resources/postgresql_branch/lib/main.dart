import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_postgresql_branch/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwritePostgresqlBranchStack extends pulumi.Stack {
  AppwritePostgresqlBranchStack() {
    final main = appwrite.PostgresqlDatabase(
      'main',
      args: appwrite.PostgresqlDatabaseArgs(
        name: "main".output(),
        specification: "s-1vcpu-1gb".output(),
      ),
    );

    final preview = appwrite.PostgresqlBranch(
      'preview',
      args: appwrite.PostgresqlBranchArgs(
        databaseId: main.postgresqlDatabaseId,
        branchId: "preview".output(),
      ),
    );

    final ephemeral = appwrite.PostgresqlBranch(
      'ephemeral',
      args: appwrite.PostgresqlBranchArgs(
        databaseId: main.postgresqlDatabaseId,
        branchId: "ci-run".output(),
        ttl: 3600.output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'mainId': main.postgresqlDatabaseId,
      'previewId': preview.branchId,
      'ephemeralId': ephemeral.branchId,
    });
  }
}

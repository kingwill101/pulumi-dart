import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `examples/resources/appwrite_tablesdb/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteTablesdbStack extends pulumi.Stack {
  AppwriteTablesdbStack() {
    final main = appwrite.Tablesdb(
      'main',
      args: appwrite.TablesdbArgs(name: 'main'.output()),
    );

    final staging = appwrite.Tablesdb(
      'staging',
      args: appwrite.TablesdbArgs(
        name: 'staging'.output(),
        enabled: false.output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'mainDatabaseId': main.tablesdbId,
      'stagingDatabaseId': staging.tablesdbId,
    });
  }
}

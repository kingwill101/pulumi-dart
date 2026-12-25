import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `data-sources/appwrite_tablesdb/data-source.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteTablesdbDataStack extends pulumi.Stack {
  AppwriteTablesdbDataStack() {
    final main = appwrite.getTablesdbOutput(
      appwrite.GetTablesdbArgs(id: "main".output()),
    );

    registerOutputs(<String, Object?>{
      'database_name': main.apply((r) => r.name),
    });
  }
}

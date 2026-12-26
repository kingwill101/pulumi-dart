import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_tablesdb_table/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteTablesdbTableStack extends pulumi.Stack {
  AppwriteTablesdbTableStack() {
    final main = appwrite.Tablesdb(
      'main',
      args: appwrite.TablesdbArgs(name: "main".output()),
    );

    final users = appwrite.TablesdbTable(
      'users',
      args: appwrite.TablesdbTableArgs(
        databaseId: main.tablesdbId,
        name: "users".output(),
      ),
    );

    final posts = appwrite.TablesdbTable(
      'posts',
      args: appwrite.TablesdbTableArgs(
        databaseId: main.tablesdbId,
        name: "posts".output(),
        rowSecurity: true.output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'mainId': main.tablesdbId,
      'usersId': users.tablesdbTableId,
      'postsId': posts.tablesdbTableId,
    });
  }
}

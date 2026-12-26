import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_tablesdb_index/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteTablesdbIndexStack extends pulumi.Stack {
  AppwriteTablesdbIndexStack() {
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

    final email = appwrite.TablesdbColumn(
      'email',
      args: appwrite.TablesdbColumnArgs(
        databaseId: main.tablesdbId,
        tableId: users.tablesdbTableId,
        key: "email".output(),
        type: "email".output(),
        required: true.output(),
      ),
    );

    final name = appwrite.TablesdbColumn(
      'name',
      args: appwrite.TablesdbColumnArgs(
        databaseId: main.tablesdbId,
        tableId: users.tablesdbTableId,
        key: "name".output(),
        type: "varchar".output(),
        size: 255.output(),
        required: true.output(),
      ),
    );

    final emailUnique = appwrite.TablesdbIndex(
      'email_unique',
      args: appwrite.TablesdbIndexArgs(
        databaseId: main.tablesdbId,
        tableId: users.tablesdbTableId,
        key: "email_unique".output(),
        type: "unique".output(),
        columns: pulumi.Output.all([email.key]).apply((values) => values),
      ),
    );

    final nameIndex = appwrite.TablesdbIndex(
      'name_index',
      args: appwrite.TablesdbIndexArgs(
        databaseId: main.tablesdbId,
        tableId: users.tablesdbTableId,
        key: "name_index".output(),
        type: "key".output(),
        columns: pulumi.Output.all([name.key]).apply((values) => values),
        orders: ["asc"].output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'mainId': main.tablesdbId,
      'usersId': users.tablesdbTableId,
      'emailId': email.tableId,
      'nameId': name.tableId,
      'emailUniqueId': emailUnique.tableId,
      'nameIndexId': nameIndex.tableId,
    });
  }
}

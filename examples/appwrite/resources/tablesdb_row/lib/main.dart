import 'dart:convert';

import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_tablesdb_row/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteTablesdbRowStack extends pulumi.Stack {
  AppwriteTablesdbRowStack() {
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

    final alice = appwrite.TablesdbRow(
      'alice',
      args: appwrite.TablesdbRowArgs(
        databaseId: main.tablesdbId,
        tableId: users.tablesdbTableId,
        data: jsonEncode({"name": "alice", "email": "alice@example.com"})
            .output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'mainId': main.tablesdbId,
      'usersId': users.tablesdbTableId,
      'nameId': name.tableId,
      'emailId': email.tableId,
      'aliceId': alice.tablesdbRowId,
    });
  }
}

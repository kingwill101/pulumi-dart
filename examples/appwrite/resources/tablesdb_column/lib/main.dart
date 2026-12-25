import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_appwrite/index.dart' as appwrite;

/// Ported from the Terraform example
/// `resources/appwrite_tablesdb_column/resource.tf` in
/// `appwrite/terraform-provider-appwrite`.
class AppwriteTablesdbColumnStack extends pulumi.Stack {
  AppwriteTablesdbColumnStack() {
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

    final age = appwrite.TablesdbColumn(
      'age',
      args: appwrite.TablesdbColumnArgs(
        databaseId: main.tablesdbId,
        tableId: users.tablesdbTableId,
        key: "age".output(),
        type: "integer".output(),
        min: 0.output(),
        max: 150.output(),
      ),
    );

    final active = appwrite.TablesdbColumn(
      'active',
      args: appwrite.TablesdbColumnArgs(
        databaseId: main.tablesdbId,
        tableId: users.tablesdbTableId,
        key: "active".output(),
        type: "boolean".output(),
        default_: "true".output(),
      ),
    );

    final score = appwrite.TablesdbColumn(
      'score',
      args: appwrite.TablesdbColumnArgs(
        databaseId: main.tablesdbId,
        tableId: users.tablesdbTableId,
        key: "score".output(),
        type: "float".output(),
        floatMin: 0.0.output(),
        floatMax: 100.0.output(),
      ),
    );

    final role = appwrite.TablesdbColumn(
      'role',
      args: appwrite.TablesdbColumnArgs(
        databaseId: main.tablesdbId,
        tableId: users.tablesdbTableId,
        key: "role".output(),
        type: "enum".output(),
        elements: ["admin", "editor", "viewer"].output(),
        default_: "viewer".output(),
      ),
    );

    final joinedAt = appwrite.TablesdbColumn(
      'joined_at',
      args: appwrite.TablesdbColumnArgs(
        databaseId: main.tablesdbId,
        tableId: users.tablesdbTableId,
        key: "joined_at".output(),
        type: "datetime".output(),
      ),
    );

    final tags = appwrite.TablesdbColumn(
      'tags',
      args: appwrite.TablesdbColumnArgs(
        databaseId: main.tablesdbId,
        tableId: users.tablesdbTableId,
        key: "tags".output(),
        type: "varchar".output(),
        size: 64.output(),
        array: true.output(),
      ),
    );

    final location = appwrite.TablesdbColumn(
      'location',
      args: appwrite.TablesdbColumnArgs(
        databaseId: main.tablesdbId,
        tableId: users.tablesdbTableId,
        key: "location".output(),
        type: "point".output(),
      ),
    );

    final author = appwrite.TablesdbColumn(
      'author',
      args: appwrite.TablesdbColumnArgs(
        databaseId: main.tablesdbId,
        tableId: posts.tablesdbTableId,
        relatedTableId: users.tablesdbTableId,
        type: "relationship".output(),
        relationshipType: "manyToOne".output(),
        twoWay: true.output(),
        twoWayKey: "posts".output(),
        onDelete: "cascade".output(),
      ),
    );

    registerOutputs(<String, Object?>{
      'mainId': main.tablesdbId,
      'usersId': users.tablesdbTableId,
      'postsId': posts.tablesdbTableId,
      'nameId': name.tableId,
      'emailId': email.tableId,
      'ageId': age.tableId,
      'activeId': active.tableId,
      'scoreId': score.tableId,
      'roleId': role.tableId,
      'joinedAtId': joinedAt.tableId,
      'tagsId': tags.tableId,
      'locationId': location.tableId,
      'authorId': author.tableId,
    });
  }
}

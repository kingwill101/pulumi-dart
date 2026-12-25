import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_tablesdb_tablesdb_args_doc}
/// The set of arguments for Tablesdb.
/// {@endtemplate}
/// {@macro pulumi_index_tablesdb_tablesdb_args_doc}
class const TablesdbArgs({
  /// Whether the database is enabled. Defaults to true.
  final pulumi.Input<bool?>? enabled,

  /// The database name.
  final pulumi.Input<String?>? name,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The database ID. Must be unique within the project. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? tablesdbId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'name': ?name,
      'projectId': ?projectId,
      'tablesdbId': ?tablesdbId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      tablesdbId: pulumi.decodeOptionalInput(
        map['tablesdbId'],
        pulumi.decodeString,
      ),
    );
  }
}

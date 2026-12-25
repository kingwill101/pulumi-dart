import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_postgresql_extension_postgresql_extension_args_doc}
/// The set of arguments for PostgresqlExtension.
/// {@endtemplate}
/// {@macro pulumi_index_postgresql_extension_postgresql_extension_args_doc}
class const PostgresqlExtensionArgs({
  /// The dedicated database ID to install the extension into. Changing this forces a new resource to be created.
  required final pulumi.Input<String> databaseId,

  /// The extension name, for example `postgis` or `pgTrgm`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseId': databaseId,
      'name': ?name,
      'projectId': ?projectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseId: pulumi.decodeInput(map['databaseId'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
    );
  }
}

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_postgresql_extensions_get_postgresql_extensions_args_doc}
/// Arguments for getPostgresqlExtensions.
/// {@endtemplate}
/// {@macro pulumi_index_get_postgresql_extensions_get_postgresql_extensions_args_doc}
class const GetPostgresqlExtensionsArgs({
  required final pulumi.Input<String> databaseId,
  final pulumi.Input<String?>? projectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'databaseId': databaseId, 'projectId': ?projectId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseId: pulumi.decodeInput(map['databaseId'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
    );
  }
}

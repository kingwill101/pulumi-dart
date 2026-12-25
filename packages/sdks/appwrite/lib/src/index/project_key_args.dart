import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_project_key_project_key_args_doc}
/// The set of arguments for ProjectKey.
/// {@endtemplate}
/// {@macro pulumi_index_project_key_project_key_args_doc}
class const ProjectKeyArgs({
  /// The expiration timestamp in ISO 8601 format. Omit for no expiration.
  final pulumi.Input<String?>? expire,

  /// The API key name.
  final pulumi.Input<String?>? name,

  /// The Appwrite organization ID. Defaults to the provider-level organization_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? organizationId,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The API key ID. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectKeyId,

  /// The permission scopes granted to the API key. A maximum of 100 scopes is allowed.
  required final pulumi.Input<List<String>> scopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expire': ?expire,
      'name': ?name,
      'organizationId': ?organizationId,
      'projectId': ?projectId,
      'projectKeyId': ?projectKeyId,
      'scopes': scopes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expire: pulumi.decodeOptionalInput(map['expire'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeOptionalInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      projectKeyId: pulumi.decodeOptionalInput(
        map['projectKeyId'],
        pulumi.decodeString,
      ),
      scopes: pulumi.decodeInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

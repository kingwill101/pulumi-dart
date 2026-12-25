import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ProjectKey resources.
class const ProjectKeyState({
  /// The most recent access timestamp in ISO 8601 format.
  final pulumi.Input<String?>? accessedAt,

  /// The API key creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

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
  final pulumi.Input<List<String>?>? scopes,

  /// The SDKs that have used this API key.
  final pulumi.Input<List<String>?>? sdks,

  /// The API key secret.
  final pulumi.Input<String?>? secret,

  /// The API key last update timestamp in ISO 8601 format.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessedAt': ?accessedAt,
      'createdAt': ?createdAt,
      'expire': ?expire,
      'name': ?name,
      'organizationId': ?organizationId,
      'projectId': ?projectId,
      'projectKeyId': ?projectKeyId,
      'scopes': ?scopes,
      'sdks': ?sdks,
      'secret': ?secret,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessedAt: pulumi.decodeOptionalInput(
        map['accessedAt'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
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
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sdks: pulumi.decodeOptionalInput(
        map['sdks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      secret: pulumi.decodeOptionalInput(map['secret'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}

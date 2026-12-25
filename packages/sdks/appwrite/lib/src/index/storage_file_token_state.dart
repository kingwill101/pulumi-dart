import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering StorageFileToken resources.
class const StorageFileTokenState({
  /// When the token was last used, in ISO 8601 format. Appwrite updates it at most once a day. Empty until the token is first used.
  final pulumi.Input<String?>? accessedAt,

  /// The ID of the bucket holding the file. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? bucketId,

  /// The token creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

  /// When the token stops working, as an RFC 3339 timestamp such as `2030-01-01T00:00:00Z`. Appwrite refuses a time in the past. Omit for a token that never expires; removing it from a token that has one makes the token permanent. Updated in place.
  final pulumi.Input<String?>? expire,

  /// The ID of the file the token grants access to. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? fileId,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The token's secret, a JWT to pass as the `token` query parameter of the file's view, download or preview URL. It encodes the expiry, so it changes whenever `expire` does.
  final pulumi.Input<String?>? secret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessedAt': ?accessedAt,
      'bucketId': ?bucketId,
      'createdAt': ?createdAt,
      'expire': ?expire,
      'fileId': ?fileId,
      'projectId': ?projectId,
      'secret': ?secret,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessedAt: pulumi.decodeOptionalInput(
        map['accessedAt'],
        pulumi.decodeString,
      ),
      bucketId: pulumi.decodeOptionalInput(
        map['bucketId'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      expire: pulumi.decodeOptionalInput(map['expire'], pulumi.decodeString),
      fileId: pulumi.decodeOptionalInput(map['fileId'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      secret: pulumi.decodeOptionalInput(map['secret'], pulumi.decodeString),
    );
  }
}

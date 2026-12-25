import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_storage_file_token_storage_file_token_args_doc}
/// The set of arguments for StorageFileToken.
/// {@endtemplate}
/// {@macro pulumi_index_storage_file_token_storage_file_token_args_doc}
class const StorageFileTokenArgs({
  /// The ID of the bucket holding the file. Changing this forces a new resource to be created.
  required final pulumi.Input<String> bucketId,

  /// When the token stops working, as an RFC 3339 timestamp such as `2030-01-01T00:00:00Z`. Appwrite refuses a time in the past. Omit for a token that never expires; removing it from a token that has one makes the token permanent. Updated in place.
  final pulumi.Input<String?>? expire,

  /// The ID of the file the token grants access to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> fileId,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketId': bucketId,
      'expire': ?expire,
      'fileId': fileId,
      'projectId': ?projectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketId: pulumi.decodeInput(map['bucketId'], pulumi.decodeString),
      expire: pulumi.decodeOptionalInput(map['expire'], pulumi.decodeString),
      fileId: pulumi.decodeInput(map['fileId'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
    );
  }
}

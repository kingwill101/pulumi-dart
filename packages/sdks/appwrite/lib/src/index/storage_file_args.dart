import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_storage_file_storage_file_args_doc}
/// The set of arguments for StorageFile.
/// {@endtemplate}
/// {@macro pulumi_index_storage_file_storage_file_args_doc}
class const StorageFileArgs({
  /// The bucket ID. Changing this forces a new resource to be created.
  required final pulumi.Input<String> bucketId,

  /// The local path to the file to upload. Changing this forces a new resource to be created.
  required final pulumi.Input<String> filePath,

  /// The file name.
  final pulumi.Input<String?>? name,

  /// File permissions.
  final pulumi.Input<List<String>?>? permissions,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The file ID. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? storageFileId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketId': bucketId,
      'filePath': filePath,
      'name': ?name,
      'permissions': ?permissions,
      'projectId': ?projectId,
      'storageFileId': ?storageFileId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketId: pulumi.decodeInput(map['bucketId'], pulumi.decodeString),
      filePath: pulumi.decodeInput(map['filePath'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      storageFileId: pulumi.decodeOptionalInput(
        map['storageFileId'],
        pulumi.decodeString,
      ),
    );
  }
}

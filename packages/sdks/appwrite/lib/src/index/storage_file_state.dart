import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering StorageFile resources.
class const StorageFileState({
  /// The bucket ID. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? bucketId,

  /// The file creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

  /// The local path to the file to upload. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? filePath,

  /// The file MIME type.
  final pulumi.Input<String?>? mimeType,

  /// The file name.
  final pulumi.Input<String?>? name,

  /// File permissions.
  final pulumi.Input<List<String>?>? permissions,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The original file size in bytes.
  final pulumi.Input<int?>? sizeOriginal,

  /// The file ID. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? storageFileId,

  /// The file last update timestamp in ISO 8601 format.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketId': ?bucketId,
      'createdAt': ?createdAt,
      'filePath': ?filePath,
      'mimeType': ?mimeType,
      'name': ?name,
      'permissions': ?permissions,
      'projectId': ?projectId,
      'sizeOriginal': ?sizeOriginal,
      'storageFileId': ?storageFileId,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketId: pulumi.decodeOptionalInput(
        map['bucketId'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      filePath: pulumi.decodeOptionalInput(
        map['filePath'],
        pulumi.decodeString,
      ),
      mimeType: pulumi.decodeOptionalInput(
        map['mimeType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      sizeOriginal: pulumi.decodeOptionalInput(
        map['sizeOriginal'],
        pulumi.decodeInt,
      ),
      storageFileId: pulumi.decodeOptionalInput(
        map['storageFileId'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}

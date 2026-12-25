import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering StorageBucket resources.
class const StorageBucketState({
  /// List of allowed file extensions. An empty list allows all extensions.
  final pulumi.Input<List<String>?>? allowedFileExtensions,

  /// Whether virus scanning is enabled. Defaults to true.
  final pulumi.Input<bool?>? antivirus,

  /// Compression algorithm: none, gzip, or zstd. Defaults to none.
  final pulumi.Input<String?>? compression,

  /// The bucket creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

  /// Whether the bucket is enabled. Defaults to true.
  final pulumi.Input<bool?>? enabled,

  /// Whether bucket encryption is enabled. Defaults to true.
  final pulumi.Input<bool?>? encryption,

  /// Whether file-level security is enabled. When enabled, users can access files for which they have been granted permissions. Defaults to false.
  final pulumi.Input<bool?>? fileSecurity,

  /// Maximum file size in bytes.
  final pulumi.Input<int?>? maximumFileSize,

  /// The bucket name.
  final pulumi.Input<String?>? name,

  /// Bucket-level permissions.
  final pulumi.Input<List<String>?>? permissions,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The bucket ID. Must be unique within the project. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? storageBucketId,

  /// Whether image transformations are enabled. Defaults to false.
  final pulumi.Input<bool?>? transformations_,

  /// The bucket last update timestamp in ISO 8601 format.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedFileExtensions': ?allowedFileExtensions,
      'antivirus': ?antivirus,
      'compression': ?compression,
      'createdAt': ?createdAt,
      'enabled': ?enabled,
      'encryption': ?encryption,
      'fileSecurity': ?fileSecurity,
      'maximumFileSize': ?maximumFileSize,
      'name': ?name,
      'permissions': ?permissions,
      'projectId': ?projectId,
      'storageBucketId': ?storageBucketId,
      'transformations': ?transformations_,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedFileExtensions: pulumi.decodeOptionalInput(
        map['allowedFileExtensions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      antivirus: pulumi.decodeOptionalInput(
        map['antivirus'],
        pulumi.decodeBool,
      ),
      compression: pulumi.decodeOptionalInput(
        map['compression'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      encryption: pulumi.decodeOptionalInput(
        map['encryption'],
        pulumi.decodeBool,
      ),
      fileSecurity: pulumi.decodeOptionalInput(
        map['fileSecurity'],
        pulumi.decodeBool,
      ),
      maximumFileSize: pulumi.decodeOptionalInput(
        map['maximumFileSize'],
        pulumi.decodeInt,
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
      storageBucketId: pulumi.decodeOptionalInput(
        map['storageBucketId'],
        pulumi.decodeString,
      ),
      transformations_: pulumi.decodeOptionalInput(
        map['transformations'],
        pulumi.decodeBool,
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}

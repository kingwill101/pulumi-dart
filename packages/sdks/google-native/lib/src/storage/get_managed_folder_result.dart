// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getManagedFolder.
class const GetManagedFolderResult({
  /// The name of the bucket containing this managed folder.
  final String? bucket,

  /// The creation time of the managed folder in RFC 3339 format.
  final String? createTime,

  /// The kind of item this is. For managed folders, this is always storage#managedFolder.
  final String? kind,

  /// The version of the metadata for this managed folder. Used for preconditions and for detecting changes in metadata.
  final String? metageneration,

  /// The name of the managed folder. Required if not specified by URL parameter.
  final String? name,

  /// The link to this managed folder.
  final String? selfLink,

  /// The last update time of the managed folder metadata in RFC 3339 format.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': ?bucket,
      'createTime': ?createTime,
      'kind': ?kind,
      'metageneration': ?metageneration,
      'name': ?name,
      'selfLink': ?selfLink,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeOptional(map['bucket'], pulumi.decodeString),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      metageneration: pulumi.decodeOptional(
        map['metageneration'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}

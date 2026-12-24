// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getFile.
class const GetFileResult({
  /// Creation time (RFC 3339).
  final String? createTime,
  final String? fileId,

  /// Map of hash type (e.g. `SHA256`, `MD5`) to the corresponding hash value reported by Artifact Registry.
  final Map<String, String>? hashes,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,

  /// The fully-qualified file resource name (`projects/.../files/...`).
  final String? name,

  /// Base64-encoded SHA-256 of the downloaded file contents.
  final String? outputBase64sha256,
  final String? outputPath,

  /// Hex-encoded SHA-256 of the downloaded file contents.
  final String? outputSha256,
  final bool? overwrite,
  final String? project,
  final String? repositoryId,

  /// Size of the file in bytes, as reported by Artifact Registry.
  final int? sizeBytes,

  /// Last update time (RFC 3339).
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'fileId': ?fileId,
      'hashes': ?hashes,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'outputBase64sha256': ?outputBase64sha256,
      'outputPath': ?outputPath,
      'outputSha256': ?outputSha256,
      'overwrite': ?overwrite,
      'project': ?project,
      'repositoryId': ?repositoryId,
      'sizeBytes': ?sizeBytes,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      fileId: pulumi.decodeOptional(map['fileId'], pulumi.decodeString),
      hashes: pulumi.decodeOptional(
        map['hashes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      outputBase64sha256: pulumi.decodeOptional(
        map['outputBase64sha256'],
        pulumi.decodeString,
      ),
      outputPath: pulumi.decodeOptional(map['outputPath'], pulumi.decodeString),
      outputSha256: pulumi.decodeOptional(
        map['outputSha256'],
        pulumi.decodeString,
      ),
      overwrite: pulumi.decodeOptional(map['overwrite'], pulumi.decodeBool),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      repositoryId: pulumi.decodeOptional(
        map['repositoryId'],
        pulumi.decodeString,
      ),
      sizeBytes: pulumi.decodeOptional(map['sizeBytes'], pulumi.decodeInt),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}

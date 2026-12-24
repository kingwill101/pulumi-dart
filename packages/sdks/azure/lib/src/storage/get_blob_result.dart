// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getBlob.
class const GetBlobResult({
  /// The access tier of the storage blob.
  final String? accessTier,

  /// The MD5 sum of the blob contents.
  final String? contentMd5,

  /// The content type of the storage blob.
  final String? contentType,

  /// The encryption scope for this blob.
  final String? encryptionScope,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A map of custom blob metadata.
  final Map<String, String>? metadata,
  final String? name,
  final String? storageAccountName,
  final String? storageContainerId,
  final String? storageContainerName,

  /// The type of the storage blob
  final String? type,

  /// The URL of the storage blob.
  final String? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessTier': ?accessTier,
      'contentMd5': ?contentMd5,
      'contentType': ?contentType,
      'encryptionScope': ?encryptionScope,
      'id': ?id,
      'metadata': ?metadata,
      'name': ?name,
      'storageAccountName': ?storageAccountName,
      'storageContainerId': ?storageContainerId,
      'storageContainerName': ?storageContainerName,
      'type': ?type,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessTier: pulumi.decodeOptional(map['accessTier'], pulumi.decodeString),
      contentMd5: pulumi.decodeOptional(map['contentMd5'], pulumi.decodeString),
      contentType: pulumi.decodeOptional(
        map['contentType'],
        pulumi.decodeString,
      ),
      encryptionScope: pulumi.decodeOptional(
        map['encryptionScope'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      metadata: pulumi.decodeOptional(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      storageAccountName: pulumi.decodeOptional(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
      storageContainerId: pulumi.decodeOptional(
        map['storageContainerId'],
        pulumi.decodeString,
      ),
      storageContainerName: pulumi.decodeOptional(
        map['storageContainerName'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      url: pulumi.decodeOptional(map['url'], pulumi.decodeString),
    );
  }
}

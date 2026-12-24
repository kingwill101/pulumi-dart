// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getStorageContainer.
class const GetStorageContainerResult({
  /// The Access Level configured for this Container.
  final String? containerAccessType,

  /// The default encryption scope in use for blobs uploaded to this container.
  final String? defaultEncryptionScope,

  /// Whether blobs are allowed to override the default encryption scope for this container.
  final bool? encryptionScopeOverrideEnabled,

  /// Is there an Immutability Policy configured on this Storage Container?
  final bool? hasImmutabilityPolicy,

  /// Is there a Legal Hold configured on this Storage Container?
  final bool? hasLegalHold,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A mapping of MetaData for this Container.
  final Map<String, String>? metadata,
  final String? name,
  final String? resourceManagerId,
  final String? storageAccountId,
  final String? storageAccountName,

  /// The data plane URL of the Storage Container in the format of `&lt;storage blob endpoint&gt;/&lt;container name&gt;`. E.g. `https://example.blob.core.windows.net/mycontainer`.
  final String? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerAccessType': ?containerAccessType,
      'defaultEncryptionScope': ?defaultEncryptionScope,
      'encryptionScopeOverrideEnabled': ?encryptionScopeOverrideEnabled,
      'hasImmutabilityPolicy': ?hasImmutabilityPolicy,
      'hasLegalHold': ?hasLegalHold,
      'id': ?id,
      'metadata': ?metadata,
      'name': ?name,
      'resourceManagerId': ?resourceManagerId,
      'storageAccountId': ?storageAccountId,
      'storageAccountName': ?storageAccountName,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerAccessType: pulumi.decodeOptional(
        map['containerAccessType'],
        pulumi.decodeString,
      ),
      defaultEncryptionScope: pulumi.decodeOptional(
        map['defaultEncryptionScope'],
        pulumi.decodeString,
      ),
      encryptionScopeOverrideEnabled: pulumi.decodeOptional(
        map['encryptionScopeOverrideEnabled'],
        pulumi.decodeBool,
      ),
      hasImmutabilityPolicy: pulumi.decodeOptional(
        map['hasImmutabilityPolicy'],
        pulumi.decodeBool,
      ),
      hasLegalHold: pulumi.decodeOptional(
        map['hasLegalHold'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      metadata: pulumi.decodeOptional(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceManagerId: pulumi.decodeOptional(
        map['resourceManagerId'],
        pulumi.decodeString,
      ),
      storageAccountId: pulumi.decodeOptional(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      storageAccountName: pulumi.decodeOptional(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeOptional(map['url'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getConfigurationKey.
class const GetConfigurationKeyResult({
  final String? configurationStoreId,

  /// The content type of the App Configuration Key.
  final String? contentType,

  /// The ETag of the key.
  final String? etag,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? key,
  final String? label,

  /// Is this App Configuration Key be Locked to prevent changes.
  final bool? locked,

  /// A mapping of tags assigned to the resource.
  final Map<String, String>? tags,

  /// The type of the App Configuration Key. It can either be `kv` (simple [key/value](https://docs.microsoft.com/azure/azure-app-configuration/concept-key-value)) or `vault` (where the value is a reference to a [Key Vault Secret](https://azure.microsoft.com/en-gb/services/key-vault/).
  final String? type,

  /// The value of the App Configuration Key.
  final String? value,

  /// The ID of the vault secret this App Configuration Key refers to, when `type` is `vault`.
  final String? vaultKeyReference,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationStoreId': ?configurationStoreId,
      'contentType': ?contentType,
      'etag': ?etag,
      'id': ?id,
      'key': ?key,
      'label': ?label,
      'locked': ?locked,
      'tags': ?tags,
      'type': ?type,
      'value': ?value,
      'vaultKeyReference': ?vaultKeyReference,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationStoreId: pulumi.decodeOptional(
        map['configurationStoreId'],
        pulumi.decodeString,
      ),
      contentType: pulumi.decodeOptional(
        map['contentType'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      key: pulumi.decodeOptional(map['key'], pulumi.decodeString),
      label: pulumi.decodeOptional(map['label'], pulumi.decodeString),
      locked: pulumi.decodeOptional(map['locked'], pulumi.decodeBool),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      value: pulumi.decodeOptional(map['value'], pulumi.decodeString),
      vaultKeyReference: pulumi.decodeOptional(
        map['vaultKeyReference'],
        pulumi.decodeString,
      ),
    );
  }
}

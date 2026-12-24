// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetConfigurationKeysItem({
  /// The content type of the App Configuration Key.
  required final pulumi.Input<String> contentType,

  /// The ETag of the key.
  required final pulumi.Input<String> etag,

  /// The name of the App Configuration Keys to look up.
  required final pulumi.Input<String> key,

  /// The label of the App Configuration Keys tp look up.
  required final pulumi.Input<String> label,

  /// Is this App Configuration Key be Locked to prevent changes.
  required final pulumi.Input<bool> locked,

  /// A mapping of tags assigned to the resource.
  required final pulumi.Input<Map<String, String>> tags,

  /// The type of the App Configuration Key. It can either be `kv` (simple [key/value](https://docs.microsoft.com/azure/azure-app-configuration/concept-key-value)) or `vault` (where the value is a reference to a [Key Vault Secret](https://azure.microsoft.com/en-gb/services/key-vault/).
  required final pulumi.Input<String> type,

  /// The value of the App Configuration Key.
  required final pulumi.Input<String> value,

  /// The ID of the vault secret this App Configuration Key refers to, when `type` is `vault`.
  required final pulumi.Input<String> vaultKeyReference,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentType': contentType,
      'etag': etag,
      'key': key,
      'label': label,
      'locked': locked,
      'tags': tags,
      'type': type,
      'value': value,
      'vaultKeyReference': vaultKeyReference,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentType: pulumi.decodeInput(map['contentType'], pulumi.decodeString),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      label: pulumi.decodeInput(map['label'], pulumi.decodeString),
      locked: pulumi.decodeInput(map['locked'], pulumi.decodeBool),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
      vaultKeyReference: pulumi.decodeInput(
        map['vaultKeyReference'],
        pulumi.decodeString,
      ),
    );
  }
}

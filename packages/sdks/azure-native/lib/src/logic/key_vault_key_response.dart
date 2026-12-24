// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_key_response_attributes.dart';

/// The key vault key.
class const KeyVaultKeyResponse({
  /// The key attributes.
  final pulumi.Input<KeyVaultKeyResponseAttributes?>? attributes,

  /// The key id.
  final pulumi.Input<String?>? kid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultKeyResponseAttributes,
            Map<String, dynamic>
          >(attributes, (value) => value.toMap()),
      'kid': ?kid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeOptionalObjectInput(
        map['attributes'],
        KeyVaultKeyResponseAttributes.fromMap,
      ),
      kid: pulumi.decodeOptionalInput(map['kid'], pulumi.decodeString),
    );
  }
}

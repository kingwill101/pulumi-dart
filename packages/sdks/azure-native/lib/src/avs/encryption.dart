// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_key_vault_properties.dart';

/// The properties of customer managed encryption key
class const Encryption({
  /// The key vault where the encryption key is stored
  final pulumi.Input<EncryptionKeyVaultProperties?>? keyVaultProperties,

  /// Status of customer managed encryption key
  final pulumi.Input<dynamic>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVaultProperties':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionKeyVaultProperties,
            Map<String, dynamic>
          >(keyVaultProperties, (value) => value.toMap()),
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultProperties: pulumi.decodeOptionalObjectInput(
        map['keyVaultProperties'],
        EncryptionKeyVaultProperties.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_connection_properties.dart';
import 'key_vault_secret_object.dart';

/// Kafka Token KeyVault properties.
class const KafkaTokenKeyVaultProperties({
  /// Username to connect with.
  final pulumi.Input<String?>? username,

  /// KeyVault properties.
  required final pulumi.Input<KeyVaultConnectionProperties> vault,

  /// KeyVault secret details.
  required final pulumi.Input<KeyVaultSecretObject> vaultSecret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'username': ?username,
      'vault':
          pulumi.Input.mapInputValue<
            KeyVaultConnectionProperties,
            Map<String, dynamic>
          >(vault, (value) => value.toMap()),
      'vaultSecret':
          pulumi.Input.mapInputValue<
            KeyVaultSecretObject,
            Map<String, dynamic>
          >(vaultSecret, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
      vault: pulumi.decodeObjectInput(
        map['vault'],
        KeyVaultConnectionProperties.fromMap,
      ),
      vaultSecret: pulumi.decodeObjectInput(
        map['vaultSecret'],
        KeyVaultSecretObject.fromMap,
      ),
    );
  }
}

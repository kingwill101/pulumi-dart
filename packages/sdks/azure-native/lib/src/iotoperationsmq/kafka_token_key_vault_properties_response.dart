// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_connection_properties_response.dart';
import 'key_vault_secret_object_response.dart';

/// Kafka Token KeyVault properties.
class const KafkaTokenKeyVaultPropertiesResponse({
  /// Username to connect with.
  final pulumi.Input<String?>? username,

  /// KeyVault properties.
  required final pulumi.Input<KeyVaultConnectionPropertiesResponse> vault,

  /// KeyVault secret details.
  required final pulumi.Input<KeyVaultSecretObjectResponse> vaultSecret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'username': ?username,
      'vault':
          pulumi.Input.mapInputValue<
            KeyVaultConnectionPropertiesResponse,
            Map<String, dynamic>
          >(vault, (value) => value.toMap()),
      'vaultSecret':
          pulumi.Input.mapInputValue<
            KeyVaultSecretObjectResponse,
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
        KeyVaultConnectionPropertiesResponse.fromMap,
      ),
      vaultSecret: pulumi.decodeObjectInput(
        map['vaultSecret'],
        KeyVaultSecretObjectResponse.fromMap,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_properties.dart';

/// OAuthClientCredentials for clientId clientSecret auth.
class const OAuthClientCredentials({
  /// ClientId associated with the provider.
  required final pulumi.Input<String> clientId,

  /// Properties of the key vault.
  required final pulumi.Input<KeyVaultProperties> clientSecret,

  /// Enum for different types of AuthCredentials supported.
  /// Expected value is 'OAuthClientCredentials'.
  required final pulumi.Input<String> kind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': clientId,
      'clientSecret':
          pulumi.Input.mapInputValue<KeyVaultProperties, Map<String, dynamic>>(
            clientSecret,
            (value) => value.toMap(),
          ),
      'kind': kind,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeObjectInput(
        map['clientSecret'],
        KeyVaultProperties.fromMap,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
    );
  }
}

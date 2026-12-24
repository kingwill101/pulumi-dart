// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_properties_response.dart';

/// ApiKeyAuthCredentials class for ApiKey based Auth.
class const ApiKeyAuthCredentialsResponse({
  /// Properties of the key vault.
  required final pulumi.Input<KeyVaultPropertiesResponse> apiKey,

  /// Enum for different types of AuthCredentials supported.
  /// Expected value is 'ApiKeyAuthCredentials'.
  required final pulumi.Input<String> kind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKey':
          pulumi.Input.mapInputValue<
            KeyVaultPropertiesResponse,
            Map<String, dynamic>
          >(apiKey, (value) => value.toMap()),
      'kind': kind,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKey: pulumi.decodeObjectInput(
        map['apiKey'],
        KeyVaultPropertiesResponse.fromMap,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_credentials_properties_response.dart';

/// KeyVault properties
class const KeyVaultConnectionPropertiesResponse({
  /// KeyVault credentials.
  required final pulumi.Input<KeyVaultCredentialsPropertiesResponse>
  credentials,

  /// KeyVault directoryId.
  required final pulumi.Input<String> directoryId,

  /// KeyVault name.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentials':
          pulumi.Input.mapInputValue<
            KeyVaultCredentialsPropertiesResponse,
            Map<String, dynamic>
          >(credentials, (value) => value.toMap()),
      'directoryId': directoryId,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentials: pulumi.decodeObjectInput(
        map['credentials'],
        KeyVaultCredentialsPropertiesResponse.fromMap,
      ),
      directoryId: pulumi.decodeInput(map['directoryId'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}

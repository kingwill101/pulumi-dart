// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_credentials_properties.dart';

/// KeyVault properties
class const KeyVaultConnectionProperties({
  /// KeyVault credentials.
  required final pulumi.Input<KeyVaultCredentialsProperties> credentials,

  /// KeyVault directoryId.
  required final pulumi.Input<String> directoryId,

  /// KeyVault name.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentials':
          pulumi.Input.mapInputValue<
            KeyVaultCredentialsProperties,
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
        KeyVaultCredentialsProperties.fromMap,
      ),
      directoryId: pulumi.decodeInput(map['directoryId'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}

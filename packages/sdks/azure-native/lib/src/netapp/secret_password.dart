// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secret_password_identity.dart';
import 'secret_password_key_vault_properties.dart';

/// Access password from Azure KeyVault Secrets to connect Active Directory
class const SecretPassword({
  /// Identity used to authenticate to KeyVault. Applicable if keySource is 'Microsoft.KeyVault'.
  final pulumi.Input<SecretPasswordIdentity?>? identity,

  /// Properties provided by KeyVault.
  final pulumi.Input<SecretPasswordKeyVaultProperties?>? keyVaultProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            SecretPasswordIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'keyVaultProperties':
          ?pulumi.Input.mapOptionalInputValue<
            SecretPasswordKeyVaultProperties,
            Map<String, dynamic>
          >(keyVaultProperties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        SecretPasswordIdentity.fromMap,
      ),
      keyVaultProperties: pulumi.decodeOptionalObjectInput(
        map['keyVaultProperties'],
        SecretPasswordKeyVaultProperties.fromMap,
      ),
    );
  }
}

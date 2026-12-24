// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configure your SQL virtual machine to be able to connect to the Azure Key Vault service.
class const KeyVaultCredentialSettingsResponse({
  /// Azure Key Vault url.
  final pulumi.Input<String?>? azureKeyVaultUrl,

  /// Credential name.
  final pulumi.Input<String?>? credentialName,

  /// Enable or disable key vault credential setting.
  final pulumi.Input<bool?>? enable,

  /// Service principal name to access key vault.
  final pulumi.Input<String?>? servicePrincipalName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureKeyVaultUrl': ?azureKeyVaultUrl,
      'credentialName': ?credentialName,
      'enable': ?enable,
      'servicePrincipalName': ?servicePrincipalName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureKeyVaultUrl: pulumi.decodeOptionalInput(
        map['azureKeyVaultUrl'],
        pulumi.decodeString,
      ),
      credentialName: pulumi.decodeOptionalInput(
        map['credentialName'],
        pulumi.decodeString,
      ),
      enable: pulumi.decodeOptionalInput(map['enable'], pulumi.decodeBool),
      servicePrincipalName: pulumi.decodeOptionalInput(
        map['servicePrincipalName'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cmkidentity_definition_response.dart';

/// Definition of CMK for the factory.
class const EncryptionConfigurationResponse({
  /// User assigned identity to use to authenticate to customer's key vault. If not provided Managed Service Identity will be used.
  final pulumi.Input<CMKIdentityDefinitionResponse?>? identity,

  /// The name of the key in Azure Key Vault to use as Customer Managed Key.
  required final pulumi.Input<String> keyName,

  /// The version of the key used for CMK. If not provided, latest version will be used.
  final pulumi.Input<String?>? keyVersion,

  /// The url of the Azure Key Vault used for CMK.
  required final pulumi.Input<String> vaultBaseUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            CMKIdentityDefinitionResponse,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'keyName': keyName,
      'keyVersion': ?keyVersion,
      'vaultBaseUrl': vaultBaseUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        CMKIdentityDefinitionResponse.fromMap,
      ),
      keyName: pulumi.decodeInput(map['keyName'], pulumi.decodeString),
      keyVersion: pulumi.decodeOptionalInput(
        map['keyVersion'],
        pulumi.decodeString,
      ),
      vaultBaseUrl: pulumi.decodeInput(
        map['vaultBaseUrl'],
        pulumi.decodeString,
      ),
    );
  }
}

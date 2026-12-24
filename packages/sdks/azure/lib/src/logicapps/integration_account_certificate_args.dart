// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'integration_account_certificate_key_vault_key.dart';

/// {@template pulumi_logicapps_integration_account_certificate_integration_account_certificate_args_doc}
/// The set of arguments for IntegrationAccountCertificate.
/// {@endtemplate}
/// {@macro pulumi_logicapps_integration_account_certificate_integration_account_certificate_args_doc}
class const IntegrationAccountCertificateArgs({
  /// The name of the Logic App Integration Account. Changing this forces a new Logic App Integration Account Certificate to be created.
  required final pulumi.Input<String> integrationAccountName,

  /// A `keyVaultKey` block as documented below.
  final pulumi.Input<IntegrationAccountCertificateKeyVaultKey?>? keyVaultKey,

  /// A JSON mapping of any Metadata for this Logic App Integration Account Certificate.
  final pulumi.Input<String?>? metadata,

  /// The name which should be used for this Logic App Integration Account Certificate. Changing this forces a new Logic App Integration Account Certificate to be created.
  final pulumi.Input<String?>? name,

  /// The public certificate for the Logic App Integration Account Certificate.
  final pulumi.Input<String?>? publicCertificate,

  /// The name of the Resource Group where the Logic App Integration Account Certificate should exist. Changing this forces a new Logic App Integration Account Certificate to be created.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'integrationAccountName': integrationAccountName,
      'keyVaultKey':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationAccountCertificateKeyVaultKey,
            Map<String, dynamic>
          >(keyVaultKey, (value) => value.toMap()),
      'metadata': ?metadata,
      'name': ?name,
      'publicCertificate': ?publicCertificate,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      integrationAccountName: pulumi.decodeInput(
        map['integrationAccountName'],
        pulumi.decodeString,
      ),
      keyVaultKey: pulumi.decodeOptionalObjectInput(
        map['keyVaultKey'],
        IntegrationAccountCertificateKeyVaultKey.fromMap,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      publicCertificate: pulumi.decodeOptionalInput(
        map['publicCertificate'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

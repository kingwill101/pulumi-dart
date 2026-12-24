// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_key_reference.dart';

/// {@template pulumi_logic_integration_account_certificate_args_doc}
/// The set of arguments for IntegrationAccountCertificate.
/// {@endtemplate}
/// {@macro pulumi_logic_integration_account_certificate_args_doc}
class const IntegrationAccountCertificateArgs({
  /// The integration account certificate name.
  final pulumi.Input<String?>? certificateName,

  /// The integration account name.
  required final pulumi.Input<String> integrationAccountName,

  /// The key details in the key vault.
  final pulumi.Input<KeyVaultKeyReference?>? key,

  /// The resource location.
  final pulumi.Input<String?>? location,

  /// The metadata.
  final pulumi.Input<dynamic>? metadata,

  /// The public certificate.
  final pulumi.Input<String?>? publicCertificate,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateName': ?certificateName,
      'integrationAccountName': integrationAccountName,
      'key':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultKeyReference,
            Map<String, dynamic>
          >(key, (value) => value.toMap()),
      'location': ?location,
      'metadata': ?metadata,
      'publicCertificate': ?publicCertificate,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateName: pulumi.decodeOptionalInput(
        map['certificateName'],
        pulumi.decodeString,
      ),
      integrationAccountName: pulumi.decodeInput(
        map['integrationAccountName'],
        pulumi.decodeString,
      ),
      key: pulumi.decodeOptionalObjectInput(
        map['key'],
        KeyVaultKeyReference.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(map['metadata'], (value) => value),
      publicCertificate: pulumi.decodeOptionalInput(
        map['publicCertificate'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

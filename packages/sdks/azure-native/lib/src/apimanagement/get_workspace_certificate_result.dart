// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_contract_properties_response.dart';

/// Result data returned by getWorkspaceCertificate.
class const GetWorkspaceCertificateResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Expiration date of the certificate. The date conforms to the following format: `yyyy-MM-ddTHH:mm:ssZ` as specified by the ISO 8601 standard.
  final String? expirationDate,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// KeyVault location details of the certificate.
  final KeyVaultContractPropertiesResponse? keyVault,

  /// The name of the resource
  final String? name,

  /// Subject attribute of the certificate.
  final String? subject,

  /// Thumbprint of the certificate.
  final String? thumbprint,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'expirationDate': ?expirationDate,
      'id': ?id,
      'keyVault': ?keyVault?.toMap(),
      'name': ?name,
      'subject': ?subject,
      'thumbprint': ?thumbprint,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      expirationDate: pulumi.decodeOptional(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyVault: pulumi.decodeNullableObject(
        map['keyVault'],
        KeyVaultContractPropertiesResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      subject: pulumi.decodeOptional(map['subject'], pulumi.decodeString),
      thumbprint: pulumi.decodeOptional(map['thumbprint'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getWebPubSubCustomCertificate.
class const GetWebPubSubCustomCertificateResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Base uri of the KeyVault that stores certificate.
  final String? keyVaultBaseUri,

  /// Certificate secret name.
  final String? keyVaultSecretName,

  /// Certificate secret version.
  final String? keyVaultSecretVersion,

  /// The name of the resource
  final String? name,

  /// Provisioning state of the resource.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'keyVaultBaseUri': ?keyVaultBaseUri,
      'keyVaultSecretName': ?keyVaultSecretName,
      'keyVaultSecretVersion': ?keyVaultSecretVersion,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyVaultBaseUri: pulumi.decodeOptional(
        map['keyVaultBaseUri'],
        pulumi.decodeString,
      ),
      keyVaultSecretName: pulumi.decodeOptional(
        map['keyVaultSecretName'],
        pulumi.decodeString,
      ),
      keyVaultSecretVersion: pulumi.decodeOptional(
        map['keyVaultSecretVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hosting_environment_profile_response.dart';
import 'system_data_response.dart';

/// Result data returned by getSiteCertificateSlot.
class const GetSiteCertificateSlotResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// CNAME of the certificate to be issued via free certificate
  final String? canonicalName,

  /// Raw bytes of .cer file
  final String? cerBlob,

  /// Method of domain validation for free cert
  final String? domainValidationMethod,

  /// Certificate expiration date.
  final String? expirationDate,

  /// Friendly name of the certificate.
  final String? friendlyName,

  /// Host names the certificate applies to.
  final List<String>? hostNames,

  /// Specification for the App Service Environment to use for the certificate.
  final HostingEnvironmentProfileResponse? hostingEnvironmentProfile,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Certificate issue Date.
  final String? issueDate,

  /// Certificate issuer.
  final String? issuer,

  /// Azure Key Vault Csm resource Id.
  final String? keyVaultId,

  /// Azure Key Vault secret name.
  final String? keyVaultSecretName,

  /// Status of the Key Vault secret.
  final String? keyVaultSecretStatus,

  /// Kind of resource. If the resource is an app, you can refer to https://github.com/Azure/app-service-linux-docs/blob/master/Things_You_Should_Know/kind_property.md#app-service-resource-kind-reference for details supported values for kind.
  final String? kind,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Certificate password.
  final String? password,

  /// Pfx blob.
  final String? pfxBlob,

  /// Public key hash.
  final String? publicKeyHash,

  /// Self link.
  final String? selfLink,

  /// Resource ID of the associated App Service plan.
  final String? serverFarmId,

  /// App name.
  final String? siteName,

  /// Subject name of the certificate.
  final String? subjectName,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Certificate thumbprint.
  final String? thumbprint,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Is the certificate valid?.
  final bool? valid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'canonicalName': ?canonicalName,
      'cerBlob': ?cerBlob,
      'domainValidationMethod': ?domainValidationMethod,
      'expirationDate': ?expirationDate,
      'friendlyName': ?friendlyName,
      'hostNames': ?hostNames,
      'hostingEnvironmentProfile': ?hostingEnvironmentProfile?.toMap(),
      'id': ?id,
      'issueDate': ?issueDate,
      'issuer': ?issuer,
      'keyVaultId': ?keyVaultId,
      'keyVaultSecretName': ?keyVaultSecretName,
      'keyVaultSecretStatus': ?keyVaultSecretStatus,
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'password': ?password,
      'pfxBlob': ?pfxBlob,
      'publicKeyHash': ?publicKeyHash,
      'selfLink': ?selfLink,
      'serverFarmId': ?serverFarmId,
      'siteName': ?siteName,
      'subjectName': ?subjectName,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'thumbprint': ?thumbprint,
      'type': ?type,
      'valid': ?valid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      canonicalName: pulumi.decodeOptional(
        map['canonicalName'],
        pulumi.decodeString,
      ),
      cerBlob: pulumi.decodeOptional(map['cerBlob'], pulumi.decodeString),
      domainValidationMethod: pulumi.decodeOptional(
        map['domainValidationMethod'],
        pulumi.decodeString,
      ),
      expirationDate: pulumi.decodeOptional(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      friendlyName: pulumi.decodeOptional(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      hostNames: pulumi.decodeOptional(
        map['hostNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hostingEnvironmentProfile: pulumi.decodeNullableObject(
        map['hostingEnvironmentProfile'],
        HostingEnvironmentProfileResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      issueDate: pulumi.decodeOptional(map['issueDate'], pulumi.decodeString),
      issuer: pulumi.decodeOptional(map['issuer'], pulumi.decodeString),
      keyVaultId: pulumi.decodeOptional(map['keyVaultId'], pulumi.decodeString),
      keyVaultSecretName: pulumi.decodeOptional(
        map['keyVaultSecretName'],
        pulumi.decodeString,
      ),
      keyVaultSecretStatus: pulumi.decodeOptional(
        map['keyVaultSecretStatus'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      password: pulumi.decodeOptional(map['password'], pulumi.decodeString),
      pfxBlob: pulumi.decodeOptional(map['pfxBlob'], pulumi.decodeString),
      publicKeyHash: pulumi.decodeOptional(
        map['publicKeyHash'],
        pulumi.decodeString,
      ),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      serverFarmId: pulumi.decodeOptional(
        map['serverFarmId'],
        pulumi.decodeString,
      ),
      siteName: pulumi.decodeOptional(map['siteName'], pulumi.decodeString),
      subjectName: pulumi.decodeOptional(
        map['subjectName'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      thumbprint: pulumi.decodeOptional(map['thumbprint'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      valid: pulumi.decodeOptional(map['valid'], pulumi.decodeBool),
    );
  }
}

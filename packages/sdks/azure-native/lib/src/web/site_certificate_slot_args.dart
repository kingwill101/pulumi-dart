// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_web_site_certificate_slot_args_doc}
/// The set of arguments for SiteCertificateSlot.
/// {@endtemplate}
/// {@macro pulumi_web_site_certificate_slot_args_doc}
class const SiteCertificateSlotArgs({
  /// CNAME of the certificate to be issued via free certificate
  final pulumi.Input<String?>? canonicalName,

  /// Name of the certificate.
  final pulumi.Input<String?>? certificateName,

  /// Method of domain validation for free cert
  final pulumi.Input<String?>? domainValidationMethod,

  /// Host names the certificate applies to.
  final pulumi.Input<List<String>?>? hostNames,

  /// Azure Key Vault Csm resource Id.
  final pulumi.Input<String?>? keyVaultId,

  /// Azure Key Vault secret name.
  final pulumi.Input<String?>? keyVaultSecretName,

  /// Kind of resource. If the resource is an app, you can refer to https://github.com/Azure/app-service-linux-docs/blob/master/Things_You_Should_Know/kind_property.md#app-service-resource-kind-reference for details supported values for kind.
  final pulumi.Input<String?>? kind,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Name of the site.
  required final pulumi.Input<String> name,

  /// Certificate password.
  final pulumi.Input<String?>? password,

  /// Pfx blob.
  final pulumi.Input<String?>? pfxBlob,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource ID of the associated App Service plan.
  final pulumi.Input<String?>? serverFarmId,

  /// Name of the deployment slot. If a slot is not specified, the API will create a binding for the production slot.
  required final pulumi.Input<String> slot,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'canonicalName': ?canonicalName,
      'certificateName': ?certificateName,
      'domainValidationMethod': ?domainValidationMethod,
      'hostNames': ?hostNames,
      'keyVaultId': ?keyVaultId,
      'keyVaultSecretName': ?keyVaultSecretName,
      'kind': ?kind,
      'location': ?location,
      'name': name,
      'password': ?password,
      'pfxBlob': ?pfxBlob,
      'resourceGroupName': resourceGroupName,
      'serverFarmId': ?serverFarmId,
      'slot': slot,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      canonicalName: pulumi.decodeOptionalInput(
        map['canonicalName'],
        pulumi.decodeString,
      ),
      certificateName: pulumi.decodeOptionalInput(
        map['certificateName'],
        pulumi.decodeString,
      ),
      domainValidationMethod: pulumi.decodeOptionalInput(
        map['domainValidationMethod'],
        pulumi.decodeString,
      ),
      hostNames: pulumi.decodeOptionalInput(
        map['hostNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      keyVaultId: pulumi.decodeOptionalInput(
        map['keyVaultId'],
        pulumi.decodeString,
      ),
      keyVaultSecretName: pulumi.decodeOptionalInput(
        map['keyVaultSecretName'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      pfxBlob: pulumi.decodeOptionalInput(map['pfxBlob'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverFarmId: pulumi.decodeOptionalInput(
        map['serverFarmId'],
        pulumi.decodeString,
      ),
      slot: pulumi.decodeInput(map['slot'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

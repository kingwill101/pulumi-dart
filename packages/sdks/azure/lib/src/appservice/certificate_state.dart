// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Certificate resources.
class const CertificateState({
  /// The ID of the associated App Service plan. Must be specified when the certificate is used inside an App Service Environment hosted App Service or with Basic and Premium App Service plans. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? appServicePlanId,

  /// The expiration date for the certificate.
  final pulumi.Input<String?>? expirationDate,

  /// The friendly name of the certificate.
  final pulumi.Input<String?>? friendlyName,

  /// List of host names the certificate applies to.
  final pulumi.Input<List<String>?>? hostNames,

  /// The ID of the App Service Environment where the certificate is in use.
  final pulumi.Input<String?>? hostingEnvironmentProfileId,

  /// The issue date for the certificate.
  final pulumi.Input<String?>? issueDate,

  /// The name of the certificate issuer.
  final pulumi.Input<String?>? issuer,
  final pulumi.Input<String?>? keyVaultId,

  /// The ID of the Key Vault secret. Changing this forces a new resource to be created.
  ///
  /// &gt; **NOTE:** Exactly one of `keyVaultSecretId` or `pfxBlob` must be specified.
  final pulumi.Input<String?>? keyVaultSecretId,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the certificate. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The password to access the certificate's private key. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? password,

  /// The base64-encoded contents of the certificate. Changing this forces a new resource to be created.
  ///
  /// &gt; **NOTE:** Exactly one of `keyVaultSecretId` or `pfxBlob` must be specified.
  final pulumi.Input<String?>? pfxBlob,

  /// The name of the resource group in which to create the certificate. Changing this forces a new resource to be created.
  ///
  /// &gt; **NOTE:** The resource group must be the same as that which the app service plan is defined in - otherwise the certificate will not show as available for the app services.
  final pulumi.Input<String?>? resourceGroupName,

  /// The subject name of the certificate.
  final pulumi.Input<String?>? subjectName,
  final pulumi.Input<Map<String, String>?>? tags,

  /// The thumbprint for the certificate.
  final pulumi.Input<String?>? thumbprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appServicePlanId': ?appServicePlanId,
      'expirationDate': ?expirationDate,
      'friendlyName': ?friendlyName,
      'hostNames': ?hostNames,
      'hostingEnvironmentProfileId': ?hostingEnvironmentProfileId,
      'issueDate': ?issueDate,
      'issuer': ?issuer,
      'keyVaultId': ?keyVaultId,
      'keyVaultSecretId': ?keyVaultSecretId,
      'location': ?location,
      'name': ?name,
      'password': ?password,
      'pfxBlob': ?pfxBlob,
      'resourceGroupName': ?resourceGroupName,
      'subjectName': ?subjectName,
      'tags': ?tags,
      'thumbprint': ?thumbprint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appServicePlanId: pulumi.decodeOptionalInput(
        map['appServicePlanId'],
        pulumi.decodeString,
      ),
      expirationDate: pulumi.decodeOptionalInput(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      hostNames: pulumi.decodeOptionalInput(
        map['hostNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hostingEnvironmentProfileId: pulumi.decodeOptionalInput(
        map['hostingEnvironmentProfileId'],
        pulumi.decodeString,
      ),
      issueDate: pulumi.decodeOptionalInput(
        map['issueDate'],
        pulumi.decodeString,
      ),
      issuer: pulumi.decodeOptionalInput(map['issuer'], pulumi.decodeString),
      keyVaultId: pulumi.decodeOptionalInput(
        map['keyVaultId'],
        pulumi.decodeString,
      ),
      keyVaultSecretId: pulumi.decodeOptionalInput(
        map['keyVaultSecretId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      pfxBlob: pulumi.decodeOptionalInput(map['pfxBlob'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      subjectName: pulumi.decodeOptionalInput(
        map['subjectName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      thumbprint: pulumi.decodeOptionalInput(
        map['thumbprint'],
        pulumi.decodeString,
      ),
    );
  }
}

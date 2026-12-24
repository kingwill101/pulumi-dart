// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_certificate_certificate_args_doc}
/// The set of arguments for Certificate.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_certificate_certificate_args_doc}
class const CertificateArgs({
  /// The Name of the API Management Service where this Service should be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> apiManagementName,

  /// The base-64 encoded certificate data, which must be a PFX file.
  final pulumi.Input<String?>? data,

  /// The Client ID of the User Assigned Managed Identity to use for retrieving certificate.
  ///
  /// &gt; **Note:** If not specified, will use System Assigned identity of the API Management Service.
  final pulumi.Input<String?>? keyVaultIdentityClientId,

  /// The ID of the Key Vault Secret containing the SSL Certificate, which must be of the type `application/x-pkcs12`.
  ///
  /// &gt; **Note:** Setting this field requires the `identity` block to be specified in API Management Service, since this identity is used to retrieve the Key Vault Certificate. Possible values are versioned or versionless secret ID. Auto-updating the Certificate from the Key Vault requires that Secret version isn't specified.
  final pulumi.Input<String?>? keyVaultSecretId,

  /// The name of the API Management Certificate. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The password used for this certificate.
  final pulumi.Input<String?>? password,

  /// The Name of the Resource Group where the API Management Service exists. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Either `data` or `keyVaultSecretId` must be specified - but not both.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementName': apiManagementName,
      'data': ?data,
      'keyVaultIdentityClientId': ?keyVaultIdentityClientId,
      'keyVaultSecretId': ?keyVaultSecretId,
      'name': ?name,
      'password': ?password,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementName: pulumi.decodeInput(
        map['apiManagementName'],
        pulumi.decodeString,
      ),
      data: pulumi.decodeOptionalInput(map['data'], pulumi.decodeString),
      keyVaultIdentityClientId: pulumi.decodeOptionalInput(
        map['keyVaultIdentityClientId'],
        pulumi.decodeString,
      ),
      keyVaultSecretId: pulumi.decodeOptionalInput(
        map['keyVaultSecretId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

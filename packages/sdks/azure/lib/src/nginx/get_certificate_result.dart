// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getCertificate.
class const GetCertificateResult({
  /// The path to the certificate file of the certificate.
  final String? certificateVirtualPath,

  /// The error code of the certificate error, if any.
  final String? errorCode,

  /// The error message of the certificate error, if any.
  final String? errorMessage,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The date/time the certificate was created in Azure Key Vault.
  final String? keyVaultSecretCreationDate,

  /// The ID of the Key Vault Secret for the certificate.
  final String? keyVaultSecretId,

  /// The version of the certificate.
  final String? keyVaultSecretVersion,

  /// The path to the key file of the certificate.
  final String? keyVirtualPath,
  final String? name,
  final String? nginxDeploymentId,

  /// The SHA-1 thumbprint of the certificate.
  final String? sha1Thumbprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateVirtualPath': ?certificateVirtualPath,
      'errorCode': ?errorCode,
      'errorMessage': ?errorMessage,
      'id': ?id,
      'keyVaultSecretCreationDate': ?keyVaultSecretCreationDate,
      'keyVaultSecretId': ?keyVaultSecretId,
      'keyVaultSecretVersion': ?keyVaultSecretVersion,
      'keyVirtualPath': ?keyVirtualPath,
      'name': ?name,
      'nginxDeploymentId': ?nginxDeploymentId,
      'sha1Thumbprint': ?sha1Thumbprint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateVirtualPath: pulumi.decodeOptional(
        map['certificateVirtualPath'],
        pulumi.decodeString,
      ),
      errorCode: pulumi.decodeOptional(map['errorCode'], pulumi.decodeString),
      errorMessage: pulumi.decodeOptional(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyVaultSecretCreationDate: pulumi.decodeOptional(
        map['keyVaultSecretCreationDate'],
        pulumi.decodeString,
      ),
      keyVaultSecretId: pulumi.decodeOptional(
        map['keyVaultSecretId'],
        pulumi.decodeString,
      ),
      keyVaultSecretVersion: pulumi.decodeOptional(
        map['keyVaultSecretVersion'],
        pulumi.decodeString,
      ),
      keyVirtualPath: pulumi.decodeOptional(
        map['keyVirtualPath'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nginxDeploymentId: pulumi.decodeOptional(
        map['nginxDeploymentId'],
        pulumi.decodeString,
      ),
      sha1Thumbprint: pulumi.decodeOptional(
        map['sha1Thumbprint'],
        pulumi.decodeString,
      ),
    );
  }
}

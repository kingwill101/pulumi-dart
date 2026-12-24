// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Certificate resources.
class const CertificateState({
  /// Specify the path to the certificate file of this certificate.
  final pulumi.Input<String?>? certificateVirtualPath,

  /// Specify the ID of the Key Vault Secret for this certificate.
  final pulumi.Input<String?>? keyVaultSecretId,

  /// Specify the path to the key file of this certificate.
  final pulumi.Input<String?>? keyVirtualPath,

  /// The name which should be used for this NGINX Certificate. Changing this forces a new NGINX Certificate to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the NGINX Deployment that this Certificate should be associated with. Changing this forces a new NGINX Certificate to be created.
  final pulumi.Input<String?>? nginxDeploymentId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateVirtualPath': ?certificateVirtualPath,
      'keyVaultSecretId': ?keyVaultSecretId,
      'keyVirtualPath': ?keyVirtualPath,
      'name': ?name,
      'nginxDeploymentId': ?nginxDeploymentId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateVirtualPath: pulumi.decodeOptionalInput(
        map['certificateVirtualPath'],
        pulumi.decodeString,
      ),
      keyVaultSecretId: pulumi.decodeOptionalInput(
        map['keyVaultSecretId'],
        pulumi.decodeString,
      ),
      keyVirtualPath: pulumi.decodeOptionalInput(
        map['keyVirtualPath'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nginxDeploymentId: pulumi.decodeOptionalInput(
        map['nginxDeploymentId'],
        pulumi.decodeString,
      ),
    );
  }
}

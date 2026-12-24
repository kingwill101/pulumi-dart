// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_nginx_certificate_certificate_args_doc}
/// The set of arguments for Certificate.
/// {@endtemplate}
/// {@macro pulumi_nginx_certificate_certificate_args_doc}
class const CertificateArgs({
  /// Specify the path to the certificate file of this certificate.
  required final pulumi.Input<String> certificateVirtualPath,

  /// Specify the ID of the Key Vault Secret for this certificate.
  required final pulumi.Input<String> keyVaultSecretId,

  /// Specify the path to the key file of this certificate.
  required final pulumi.Input<String> keyVirtualPath,

  /// The name which should be used for this NGINX Certificate. Changing this forces a new NGINX Certificate to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the NGINX Deployment that this Certificate should be associated with. Changing this forces a new NGINX Certificate to be created.
  required final pulumi.Input<String> nginxDeploymentId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateVirtualPath': certificateVirtualPath,
      'keyVaultSecretId': keyVaultSecretId,
      'keyVirtualPath': keyVirtualPath,
      'name': ?name,
      'nginxDeploymentId': nginxDeploymentId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateVirtualPath: pulumi.decodeInput(
        map['certificateVirtualPath'],
        pulumi.decodeString,
      ),
      keyVaultSecretId: pulumi.decodeInput(
        map['keyVaultSecretId'],
        pulumi.decodeString,
      ),
      keyVirtualPath: pulumi.decodeInput(
        map['keyVirtualPath'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nginxDeploymentId: pulumi.decodeInput(
        map['nginxDeploymentId'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_nginx_get_certificate_get_certificate_args_doc}
/// Arguments for getCertificate.
/// {@endtemplate}
/// {@macro pulumi_nginx_get_certificate_get_certificate_args_doc}
class const GetCertificateArgs({
  /// The name of the NGINX Certificate.
  required final pulumi.Input<String> name,

  /// The ID of the NGINX Deployment that the certificate is associated with.
  required final pulumi.Input<String> nginxDeploymentId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'nginxDeploymentId': nginxDeploymentId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nginxDeploymentId: pulumi.decodeInput(
        map['nginxDeploymentId'],
        pulumi.decodeString,
      ),
    );
  }
}

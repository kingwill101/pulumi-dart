// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_alpha_get_ssl_certificate_args_doc}
/// Arguments for getSslCertificate.
/// {@endtemplate}
/// {@macro pulumi_compute_alpha_get_ssl_certificate_args_doc}
class const GetSslCertificateArgs({
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> sslCertificate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'project': ?project,
      'sslCertificate': sslCertificate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      sslCertificate: pulumi.decodeInput(
        map['sslCertificate'],
        pulumi.decodeString,
      ),
    );
  }
}

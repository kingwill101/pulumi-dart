// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sqladmin_v1beta4_get_ssl_cert_sqladmin_v1beta4_args_doc}
/// Arguments for getSslCert.
/// {@endtemplate}
/// {@macro pulumi_sqladmin_v1beta4_get_ssl_cert_sqladmin_v1beta4_args_doc}
class const GetSslCertSqladminV1beta4Args({
  required final pulumi.Input<String> instance,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> sha1Fingerprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instance': instance,
      'project': ?project,
      'sha1Fingerprint': sha1Fingerprint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instance: pulumi.decodeInput(map['instance'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      sha1Fingerprint: pulumi.decodeInput(
        map['sha1Fingerprint'],
        pulumi.decodeString,
      ),
    );
  }
}

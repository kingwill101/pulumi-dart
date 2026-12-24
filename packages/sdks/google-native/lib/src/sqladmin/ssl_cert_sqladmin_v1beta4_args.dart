// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sqladmin_v1beta4_ssl_cert_sqladmin_v1beta4_args_doc}
/// The set of arguments for SslCert.
/// {@endtemplate}
/// {@macro pulumi_sqladmin_v1beta4_ssl_cert_sqladmin_v1beta4_args_doc}
class const SslCertSqladminV1beta4Args({
  /// User supplied name. Must be a distinct name from the other certificates for this instance.
  final pulumi.Input<String?>? commonName,
  required final pulumi.Input<String> instance,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commonName': ?commonName,
      'instance': instance,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commonName: pulumi.decodeOptionalInput(
        map['commonName'],
        pulumi.decodeString,
      ),
      instance: pulumi.decodeInput(map['instance'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}

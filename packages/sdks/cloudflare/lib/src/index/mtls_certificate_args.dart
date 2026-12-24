// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_mtls_certificate_mtls_certificate_args_doc}
/// The set of arguments for MtlsCertificate.
/// {@endtemplate}
/// {@macro pulumi_index_mtls_certificate_mtls_certificate_args_doc}
class const MtlsCertificateArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// Indicates whether the certificate is a CA or leaf certificate.
  required final pulumi.Input<bool> ca,

  /// The uploaded root CA certificate or certificate chain. Certificates must be provided in PEM format with the certificate matching the privateKey first in the chain.
  required final pulumi.Input<String> certificates,

  /// Optional unique name for the certificate. Only used for human readability.
  final pulumi.Input<String?>? name,

  /// The private key for the certificate. This field is only needed for specific use cases such as using a custom certificate with Zero Trust's block page.
  final pulumi.Input<String?>? privateKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'ca': ca,
      'certificates': certificates,
      'name': ?name,
      'privateKey': ?privateKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      ca: pulumi.decodeInput(map['ca'], pulumi.decodeBool),
      certificates: pulumi.decodeInput(
        map['certificates'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateKey: pulumi.decodeOptionalInput(
        map['privateKey'],
        pulumi.decodeString,
      ),
    );
  }
}

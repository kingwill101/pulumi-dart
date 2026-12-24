// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_client_certificate_client_certificate_args_doc}
/// The set of arguments for ClientCertificate.
/// {@endtemplate}
/// {@macro pulumi_index_client_certificate_client_certificate_args_doc}
class const ClientCertificateArgs({
  /// The Certificate Signing Request (CSR). Must be newline-encoded.
  required final pulumi.Input<String> csr,
  final pulumi.Input<bool?>? reactivate,

  /// The number of days the Client Certificate will be valid after the issuedOn date.
  required final pulumi.Input<int> validityDays,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'csr': csr,
      'reactivate': ?reactivate,
      'validityDays': validityDays,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      csr: pulumi.decodeInput(map['csr'], pulumi.decodeString),
      reactivate: pulumi.decodeOptionalInput(
        map['reactivate'],
        pulumi.decodeBool,
      ),
      validityDays: pulumi.decodeInput(map['validityDays'], pulumi.decodeInt),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}

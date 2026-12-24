// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_gateway_certificate_get_zero_trust_gateway_certificate_args_doc}
/// Arguments for getZeroTrustGatewayCertificate.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_gateway_certificate_get_zero_trust_gateway_certificate_args_doc}
class const GetZeroTrustGatewayCertificateArgs({
  /// Specify the Cloudflare account identifier.
  final pulumi.Input<String?>? accountId,

  /// Identify the certificate with a UUID.
  required final pulumi.Input<String> certificateId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'certificateId': certificateId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      certificateId: pulumi.decodeInput(
        map['certificateId'],
        pulumi.decodeString,
      ),
    );
  }
}

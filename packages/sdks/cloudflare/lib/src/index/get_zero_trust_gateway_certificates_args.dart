// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_gateway_certificates_get_zero_trust_gateway_certificates_args_doc}
/// Arguments for getZeroTrustGatewayCertificates.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_gateway_certificates_get_zero_trust_gateway_certificates_args_doc}
class const GetZeroTrustGatewayCertificatesArgs({
  /// Specify the Cloudflare account identifier.
  final pulumi.Input<String?>? accountId,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': ?accountId, 'maxItems': ?maxItems};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
    );
  }
}

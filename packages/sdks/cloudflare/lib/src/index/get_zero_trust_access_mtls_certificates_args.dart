// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_access_mtls_certificates_get_zero_trust_access_mtls_certificates_args_doc}
/// Arguments for getZeroTrustAccessMtlsCertificates.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_access_mtls_certificates_get_zero_trust_access_mtls_certificates_args_doc}
class const GetZeroTrustAccessMtlsCertificatesArgs({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final pulumi.Input<String?>? accountId,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'maxItems': ?maxItems,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_access_mtls_certificate_get_zero_trust_access_mtls_certificate_args_doc}
/// Arguments for getZeroTrustAccessMtlsCertificate.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_access_mtls_certificate_get_zero_trust_access_mtls_certificate_args_doc}
class const GetZeroTrustAccessMtlsCertificateArgs({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final pulumi.Input<String?>? accountId,

  /// UUID.
  required final pulumi.Input<String> certificateId,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'certificateId': certificateId,
      'zoneId': ?zoneId,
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
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}

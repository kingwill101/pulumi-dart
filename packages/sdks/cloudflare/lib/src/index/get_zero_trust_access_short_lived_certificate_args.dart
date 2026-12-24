// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_access_short_lived_certificate_get_zero_trust_access_short_lived_certificate_args_doc}
/// Arguments for getZeroTrustAccessShortLivedCertificate.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_access_short_lived_certificate_get_zero_trust_access_short_lived_certificate_args_doc}
class const GetZeroTrustAccessShortLivedCertificateArgs({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final pulumi.Input<String?>? accountId,

  /// UUID.
  required final pulumi.Input<String> appId,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'appId': appId,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}

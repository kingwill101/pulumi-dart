// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getTotalTls.
class const GetTotalTlsResult({
  /// The Certificate Authority that Total TLS certificates will be issued through. Not returned in responses when Total TLS is disabled.
  /// Available values: "google", "lets*encrypt", "ssl*com".
  final String? certificateAuthority,

  /// If enabled, Total TLS will order a hostname specific TLS certificate for any proxied A, AAAA, or CNAME record in your zone.
  final bool? enabled,

  /// Identifier.
  final String? id,

  /// The validity period in days for the certificates ordered via Total TLS. Not returned when Total TLS is disabled.
  /// Available values: 90.
  final int? validityPeriod,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateAuthority': ?certificateAuthority,
      'enabled': ?enabled,
      'id': ?id,
      'validityPeriod': ?validityPeriod,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateAuthority: pulumi.decodeOptional(
        map['certificateAuthority'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      validityPeriod: pulumi.decodeOptional(
        map['validityPeriod'],
        pulumi.decodeInt,
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}

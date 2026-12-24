// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering TotalTls resources.
class const TotalTlsState({
  /// The Certificate Authority that Total TLS certificates will be issued through. Not returned in responses when Total TLS is disabled.
  /// Available values: "google", "lets*encrypt", "ssl*com".
  final pulumi.Input<String?>? certificateAuthority,

  /// If enabled, Total TLS will order a hostname specific TLS certificate for any proxied A, AAAA, or CNAME record in your zone.
  final pulumi.Input<bool?>? enabled,

  /// The validity period in days for the certificates ordered via Total TLS. Not returned when Total TLS is disabled.
  /// Available values: 90.
  final pulumi.Input<int?>? validityPeriod,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateAuthority': ?certificateAuthority,
      'enabled': ?enabled,
      'validityPeriod': ?validityPeriod,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateAuthority: pulumi.decodeOptionalInput(
        map['certificateAuthority'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      validityPeriod: pulumi.decodeOptionalInput(
        map['validityPeriod'],
        pulumi.decodeInt,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}

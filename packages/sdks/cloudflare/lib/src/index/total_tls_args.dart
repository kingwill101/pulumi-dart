// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_total_tls_total_tls_args_doc}
/// The set of arguments for TotalTls.
/// {@endtemplate}
/// {@macro pulumi_index_total_tls_total_tls_args_doc}
class const TotalTlsArgs({
  /// The Certificate Authority that Total TLS certificates will be issued through. Not returned in responses when Total TLS is disabled.
  /// Available values: "google", "lets*encrypt", "ssl*com".
  final pulumi.Input<String?>? certificateAuthority,

  /// If enabled, Total TLS will order a hostname specific TLS certificate for any proxied A, AAAA, or CNAME record in your zone.
  required final pulumi.Input<bool> enabled,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateAuthority': ?certificateAuthority,
      'enabled': enabled,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateAuthority: pulumi.decodeOptionalInput(
        map['certificateAuthority'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}

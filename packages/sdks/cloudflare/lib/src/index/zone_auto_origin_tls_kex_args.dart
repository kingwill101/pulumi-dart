// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zone_auto_origin_tls_kex_zone_auto_origin_tls_kex_args_doc}
/// The set of arguments for ZoneAutoOriginTlsKex.
/// {@endtemplate}
/// {@macro pulumi_index_zone_auto_origin_tls_kex_zone_auto_origin_tls_kex_args_doc}
class const ZoneAutoOriginTlsKexArgs({
  /// Controls enablement of Auto-Origin TLS KEX selection for the zone.
  required final pulumi.Input<bool> enabled,
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': enabled, 'zoneId': zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}

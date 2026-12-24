// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zone_cache_reserve_zone_cache_reserve_args_doc}
/// The set of arguments for ZoneCacheReserve.
/// {@endtemplate}
/// {@macro pulumi_index_zone_cache_reserve_zone_cache_reserve_args_doc}
class const ZoneCacheReserveArgs({
  /// Value of the Cache Reserve zone setting.
  /// Available values: "on", "off".
  final pulumi.Input<String?>? value,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'value': ?value, 'zoneId': zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}

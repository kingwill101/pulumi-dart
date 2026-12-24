// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zone_cache_variants_value.dart';

/// {@template pulumi_index_zone_cache_variants_zone_cache_variants_args_doc}
/// The set of arguments for ZoneCacheVariants.
/// {@endtemplate}
/// {@macro pulumi_index_zone_cache_variants_zone_cache_variants_args_doc}
class const ZoneCacheVariantsArgs({
  /// Value of the zone setting.
  required final pulumi.Input<ZoneCacheVariantsValue> value,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'value':
          pulumi.Input.mapInputValue<
            ZoneCacheVariantsValue,
            Map<String, dynamic>
          >(value, (value) => value.toMap()),
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeObjectInput(
        map['value'],
        ZoneCacheVariantsValue.fromMap,
      ),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}

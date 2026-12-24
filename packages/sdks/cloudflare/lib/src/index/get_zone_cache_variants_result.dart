// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zone_cache_variants_value.dart';

/// Result data returned by getZoneCacheVariants.
class const GetZoneCacheVariantsResult({
  /// Whether the setting is editable.
  final bool? editable,

  /// Identifier.
  final String? id,

  /// Last time this setting was modified.
  final String? modifiedOn,

  /// Value of the zone setting.
  final GetZoneCacheVariantsValue? value,

  /// Identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'editable': ?editable,
      'id': ?id,
      'modifiedOn': ?modifiedOn,
      'value': ?value?.toMap(),
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      editable: pulumi.decodeOptional(map['editable'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      modifiedOn: pulumi.decodeOptional(map['modifiedOn'], pulumi.decodeString),
      value: pulumi.decodeNullableObject(
        map['value'],
        GetZoneCacheVariantsValue.fromMap,
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}

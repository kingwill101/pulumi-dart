// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zone_cache_variants_value.dart';

/// Input properties used for looking up and filtering ZoneCacheVariants resources.
class const ZoneCacheVariantsState({
  /// Whether the setting is editable.
  final pulumi.Input<bool?>? editable,

  /// Last time this setting was modified.
  final pulumi.Input<String?>? modifiedOn,

  /// Value of the zone setting.
  final pulumi.Input<ZoneCacheVariantsValue?>? value,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'editable': ?editable,
      'modifiedOn': ?modifiedOn,
      'value':
          ?pulumi.Input.mapOptionalInputValue<
            ZoneCacheVariantsValue,
            Map<String, dynamic>
          >(value, (value) => value.toMap()),
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      editable: pulumi.decodeOptionalInput(map['editable'], pulumi.decodeBool),
      modifiedOn: pulumi.decodeOptionalInput(
        map['modifiedOn'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalObjectInput(
        map['value'],
        ZoneCacheVariantsValue.fromMap,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering RegionalTieredCache resources.
class const RegionalTieredCacheState({
  /// Whether the setting is editable.
  final pulumi.Input<bool?>? editable,

  /// Last time this setting was modified.
  final pulumi.Input<String?>? modifiedOn,

  /// Value of the Regional Tiered Cache zone setting.
  /// Available values: "on", "off".
  final pulumi.Input<String?>? value,

  /// Identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'editable': ?editable,
      'modifiedOn': ?modifiedOn,
      'value': ?value,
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
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}

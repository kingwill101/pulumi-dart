// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nel_setting_value.dart';

/// Input properties used for looking up and filtering NelSetting resources.
class const NelSettingState({
  /// Whether the setting is editable. This is false when the zone's plan does not include NEL or the NEL product feature is not enabled.
  final pulumi.Input<bool?>? editable,

  /// When the setting was last modified. A zero value (0001-01-01T00:00:00Z) indicates the setting has never been explicitly set and is using the default value.
  final pulumi.Input<String?>? modifiedOn,

  /// The NEL configuration value.
  final pulumi.Input<NelSettingValue?>? value,

  /// Identifier of the zone.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'editable': ?editable,
      'modifiedOn': ?modifiedOn,
      'value':
          ?pulumi.Input.mapOptionalInputValue<
            NelSettingValue,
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
        NelSettingValue.fromMap,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}

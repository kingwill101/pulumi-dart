// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_nel_setting_value.dart';

/// Result data returned by getNelSetting.
class const GetNelSettingResult({
  /// Whether the setting is editable. This is false when the zone's plan does not include NEL or the NEL product feature is not enabled.
  final bool? editable,

  /// Identifier of the zone.
  final String? id,

  /// When the setting was last modified. A zero value (0001-01-01T00:00:00Z) indicates the setting has never been explicitly set and is using the default value.
  final String? modifiedOn,

  /// The NEL configuration value.
  final GetNelSettingValue? value,

  /// Identifier of the zone.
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
        GetNelSettingValue.fromMap,
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}

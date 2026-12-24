// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nel_setting_value.dart';

/// {@template pulumi_index_nel_setting_nel_setting_args_doc}
/// The set of arguments for NelSetting.
/// {@endtemplate}
/// {@macro pulumi_index_nel_setting_nel_setting_args_doc}
class const NelSettingArgs({
  /// The NEL configuration value.
  required final pulumi.Input<NelSettingValue> value,

  /// Identifier of the zone.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'value':
          pulumi.Input.mapInputValue<NelSettingValue, Map<String, dynamic>>(
            value,
            (value) => value.toMap(),
          ),
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeObjectInput(map['value'], NelSettingValue.fromMap),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}

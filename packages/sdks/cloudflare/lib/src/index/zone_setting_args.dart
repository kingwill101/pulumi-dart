// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zone_setting_zone_setting_args_doc}
/// The set of arguments for ZoneSetting.
/// {@endtemplate}
/// {@macro pulumi_index_zone_setting_zone_setting_args_doc}
class const ZoneSettingArgs({
  /// ssl-recommender enrollment setting.
  final pulumi.Input<bool?>? enabled,

  /// Setting name
  required final pulumi.Input<String> settingId,

  /// Current value of the zone setting.
  required final pulumi.Input<dynamic> value,

  /// Identifier
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'settingId': settingId,
      'value': value,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      settingId: pulumi.decodeInput(map['settingId'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], (value) => value),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}

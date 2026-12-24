// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zone_setting_get_zone_setting_args_doc}
/// Arguments for getZoneSetting.
/// {@endtemplate}
/// {@macro pulumi_index_get_zone_setting_get_zone_setting_args_doc}
class const GetZoneSettingArgs({
  /// Setting name
  required final pulumi.Input<String> settingId,

  /// Identifier
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'settingId': settingId, 'zoneId': ?zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      settingId: pulumi.decodeInput(map['settingId'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}

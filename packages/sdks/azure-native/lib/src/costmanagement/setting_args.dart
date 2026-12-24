// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'settings_properties_cache.dart';

/// {@template pulumi_costmanagement_setting_args_doc}
/// The set of arguments for Setting.
/// {@endtemplate}
/// {@macro pulumi_costmanagement_setting_args_doc}
class const SettingArgs({
  /// Array of scopes with additional details used by Cost Management in the Azure portal.
  final pulumi.Input<List<SettingsPropertiesCache>?>? cache,

  /// Sets the default scope the current user will see when they sign into Azure Cost Management in the Azure portal.
  required final pulumi.Input<String> scope,

  /// Name of the setting. Allowed values: myscope
  final pulumi.Input<String?>? settingName,

  /// Indicates what scope Cost Management in the Azure portal should default to. Allowed values: LastUsed.
  final pulumi.Input<String?>? startOn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cache':
          ?pulumi.Input.mapOptionalInputValue<
            List<SettingsPropertiesCache>,
            List<Map<String, dynamic>>
          >(
            cache,
            (value) =>
                pulumi.Input.encodeList<
                  SettingsPropertiesCache,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scope': scope,
      'settingName': ?settingName,
      'startOn': ?startOn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cache: pulumi.decodeOptionalInput(
        map['cache'],
        (value) =>
            pulumi.decodeObjectList(value, SettingsPropertiesCache.fromMap),
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      settingName: pulumi.decodeOptionalInput(
        map['settingName'],
        pulumi.decodeString,
      ),
      startOn: pulumi.decodeOptionalInput(map['startOn'], pulumi.decodeString),
    );
  }
}

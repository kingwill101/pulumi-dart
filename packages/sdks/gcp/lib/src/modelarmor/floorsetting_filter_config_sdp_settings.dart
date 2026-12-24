// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'floorsetting_filter_config_sdp_settings_advanced_config.dart';
import 'floorsetting_filter_config_sdp_settings_basic_config.dart';

class const FloorsettingFilterConfigSdpSettings({
  /// Sensitive Data Protection Advanced configuration.
  /// Structure is documented below.
  final pulumi.Input<FloorsettingFilterConfigSdpSettingsAdvancedConfig?>?
  advancedConfig,

  /// Sensitive Data Protection basic configuration.
  /// Structure is documented below.
  final pulumi.Input<FloorsettingFilterConfigSdpSettingsBasicConfig?>?
  basicConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FloorsettingFilterConfigSdpSettingsAdvancedConfig,
            Map<String, dynamic>
          >(advancedConfig, (value) => value.toMap()),
      'basicConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FloorsettingFilterConfigSdpSettingsBasicConfig,
            Map<String, dynamic>
          >(basicConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedConfig: pulumi.decodeOptionalObjectInput(
        map['advancedConfig'],
        FloorsettingFilterConfigSdpSettingsAdvancedConfig.fromMap,
      ),
      basicConfig: pulumi.decodeOptionalObjectInput(
        map['basicConfig'],
        FloorsettingFilterConfigSdpSettingsBasicConfig.fromMap,
      ),
    );
  }
}

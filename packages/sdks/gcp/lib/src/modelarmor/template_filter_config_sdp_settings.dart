// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'template_filter_config_sdp_settings_advanced_config.dart';
import 'template_filter_config_sdp_settings_basic_config.dart';

class const TemplateFilterConfigSdpSettings({
  /// Sensitive Data Protection Advanced configuration.
  /// Structure is documented below.
  final pulumi.Input<TemplateFilterConfigSdpSettingsAdvancedConfig?>?
  advancedConfig,

  /// Sensitive Data Protection basic configuration.
  /// Structure is documented below.
  final pulumi.Input<TemplateFilterConfigSdpSettingsBasicConfig?>? basicConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedConfig':
          ?pulumi.Input.mapOptionalInputValue<
            TemplateFilterConfigSdpSettingsAdvancedConfig,
            Map<String, dynamic>
          >(advancedConfig, (value) => value.toMap()),
      'basicConfig':
          ?pulumi.Input.mapOptionalInputValue<
            TemplateFilterConfigSdpSettingsBasicConfig,
            Map<String, dynamic>
          >(basicConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedConfig: pulumi.decodeOptionalObjectInput(
        map['advancedConfig'],
        TemplateFilterConfigSdpSettingsAdvancedConfig.fromMap,
      ),
      basicConfig: pulumi.decodeOptionalObjectInput(
        map['basicConfig'],
        TemplateFilterConfigSdpSettingsBasicConfig.fromMap,
      ),
    );
  }
}

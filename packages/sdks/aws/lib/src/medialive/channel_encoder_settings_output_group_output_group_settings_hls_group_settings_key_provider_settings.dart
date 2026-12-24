// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_output_group_output_group_settings_hls_group_settings_key_provider_settings_static_key_setting.dart';

class const ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettingsKeyProviderSettings({
  /// Static key settings. See `staticKeySettings` Block for details.
  final pulumi.Input<
    List<
      ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettingsKeyProviderSettingsStaticKeySetting
    >?
  >?
  staticKeySettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'staticKeySettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettingsKeyProviderSettingsStaticKeySetting
            >,
            List<Map<String, dynamic>>
          >(
            staticKeySettings,
            (value) =>
                pulumi.Input.encodeList<
                  ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettingsKeyProviderSettingsStaticKeySetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      staticKeySettings: pulumi.decodeOptionalInput(
        map['staticKeySettings'],
        (value) => pulumi.decodeObjectList(
          value,
          ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettingsKeyProviderSettingsStaticKeySetting
              .fromMap,
        ),
      ),
    );
  }
}

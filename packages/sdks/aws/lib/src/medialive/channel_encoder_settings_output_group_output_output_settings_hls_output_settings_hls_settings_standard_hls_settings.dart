// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_output_group_output_output_settings_hls_output_settings_hls_settings_standard_hls_settings_m3u8_settings.dart';

class const ChannelEncoderSettingsOutputGroupOutputOutputSettingsHlsOutputSettingsHlsSettingsStandardHlsSettings({
  /// List of audio rendition sets, separated by commas.
  final pulumi.Input<String?>? audioRenditionSets,

  /// Settings for the M3U8 container. See `m3u8Settings` Block for details.
  required final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputOutputSettingsHlsOutputSettingsHlsSettingsStandardHlsSettingsM3u8Settings
  >
  m3u8Settings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audioRenditionSets': ?audioRenditionSets,
      'm3u8Settings':
          pulumi.Input.mapInputValue<
            ChannelEncoderSettingsOutputGroupOutputOutputSettingsHlsOutputSettingsHlsSettingsStandardHlsSettingsM3u8Settings,
            Map<String, dynamic>
          >(m3u8Settings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audioRenditionSets: pulumi.decodeOptionalInput(
        map['audioRenditionSets'],
        pulumi.decodeString,
      ),
      m3u8Settings: pulumi.decodeObjectInput(
        map['m3u8Settings'],
        ChannelEncoderSettingsOutputGroupOutputOutputSettingsHlsOutputSettingsHlsSettingsStandardHlsSettingsM3u8Settings
            .fromMap,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_output_group_output_output_settings_hls_output_settings_hls_settings.dart';

class const ChannelEncoderSettingsOutputGroupOutputOutputSettingsHlsOutputSettings({
  /// Only applicable when this output is referencing an H.265 video description. Specifies whether MP4 segments should be packaged as HEV1 or HVC1.
  final pulumi.Input<String?>? h265PackagingType,

  /// Settings regarding the underlying stream. See `hlsSettings` Block for details.
  required final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputOutputSettingsHlsOutputSettingsHlsSettings
  >
  hlsSettings,

  /// String concatenated to the end of the destination filename. Required for multiple outputs of the same type.
  final pulumi.Input<String?>? nameModifier,

  /// String concatenated to the end of the destination filename.
  final pulumi.Input<String?>? segmentModifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'h265PackagingType': ?h265PackagingType,
      'hlsSettings':
          pulumi.Input.mapInputValue<
            ChannelEncoderSettingsOutputGroupOutputOutputSettingsHlsOutputSettingsHlsSettings,
            Map<String, dynamic>
          >(hlsSettings, (value) => value.toMap()),
      'nameModifier': ?nameModifier,
      'segmentModifier': ?segmentModifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      h265PackagingType: pulumi.decodeOptionalInput(
        map['h265PackagingType'],
        pulumi.decodeString,
      ),
      hlsSettings: pulumi.decodeObjectInput(
        map['hlsSettings'],
        ChannelEncoderSettingsOutputGroupOutputOutputSettingsHlsOutputSettingsHlsSettings
            .fromMap,
      ),
      nameModifier: pulumi.decodeOptionalInput(
        map['nameModifier'],
        pulumi.decodeString,
      ),
      segmentModifier: pulumi.decodeOptionalInput(
        map['segmentModifier'],
        pulumi.decodeString,
      ),
    );
  }
}

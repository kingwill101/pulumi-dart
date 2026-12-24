// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_output_group_output_output_settings_archive_output_settings_container_settings_m2ts_settings.dart';

class const ChannelEncoderSettingsOutputGroupOutputOutputSettingsArchiveOutputSettingsContainerSettings({
  final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputOutputSettingsArchiveOutputSettingsContainerSettingsM2tsSettings?
  >?
  m2tsSettings,

  /// Raw settings. Can be set as an empty block.
  final pulumi.Input<Map<String, dynamic>?>? rawSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'm2tsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsOutputGroupOutputOutputSettingsArchiveOutputSettingsContainerSettingsM2tsSettings,
            Map<String, dynamic>
          >(m2tsSettings, (value) => value.toMap()),
      'rawSettings': ?rawSettings,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      m2tsSettings: pulumi.decodeOptionalObjectInput(
        map['m2tsSettings'],
        ChannelEncoderSettingsOutputGroupOutputOutputSettingsArchiveOutputSettingsContainerSettingsM2tsSettings
            .fromMap,
      ),
      rawSettings: pulumi.decodeOptionalInput(
        map['rawSettings'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_output_group_output_output_settings_archive_output_settings_container_settings.dart';

class const ChannelEncoderSettingsOutputGroupOutputOutputSettingsArchiveOutputSettings({
  /// Settings specific to the container type of the file. See `archive_output_settings.container_settings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputOutputSettingsArchiveOutputSettingsContainerSettings?
  >?
  containerSettings,

  /// Output file extension.
  final pulumi.Input<String?>? extension,

  /// String concatenated to the end of the destination filename. Required for multiple outputs of the same type.
  final pulumi.Input<String?>? nameModifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsOutputGroupOutputOutputSettingsArchiveOutputSettingsContainerSettings,
            Map<String, dynamic>
          >(containerSettings, (value) => value.toMap()),
      'extension': ?extension,
      'nameModifier': ?nameModifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerSettings: pulumi.decodeOptionalObjectInput(
        map['containerSettings'],
        ChannelEncoderSettingsOutputGroupOutputOutputSettingsArchiveOutputSettingsContainerSettings
            .fromMap,
      ),
      extension: pulumi.decodeOptionalInput(
        map['extension'],
        pulumi.decodeString,
      ),
      nameModifier: pulumi.decodeOptionalInput(
        map['nameModifier'],
        pulumi.decodeString,
      ),
    );
  }
}

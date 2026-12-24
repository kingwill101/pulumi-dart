// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_input_attachment_input_settings_audio_selector_selector_settings.dart';

class const ChannelInputAttachmentInputSettingsAudioSelector({
  /// Name of the audio selector.
  required final pulumi.Input<String> name,

  /// Audio selector settings. See `audio_selector.selector_settings` Block for details.
  final pulumi.Input<
    ChannelInputAttachmentInputSettingsAudioSelectorSelectorSettings?
  >?
  selectorSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'selectorSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelInputAttachmentInputSettingsAudioSelectorSelectorSettings,
            Map<String, dynamic>
          >(selectorSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      selectorSettings: pulumi.decodeOptionalObjectInput(
        map['selectorSettings'],
        ChannelInputAttachmentInputSettingsAudioSelectorSelectorSettings
            .fromMap,
      ),
    );
  }
}

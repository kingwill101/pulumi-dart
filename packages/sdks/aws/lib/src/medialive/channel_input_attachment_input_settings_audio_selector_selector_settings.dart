// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_input_attachment_input_settings_audio_selector_selector_settings_audio_hls_rendition_selection.dart';
import 'channel_input_attachment_input_settings_audio_selector_selector_settings_audio_language_selection.dart';
import 'channel_input_attachment_input_settings_audio_selector_selector_settings_audio_pid_selection.dart';
import 'channel_input_attachment_input_settings_audio_selector_selector_settings_audio_track_selection.dart';

class const ChannelInputAttachmentInputSettingsAudioSelectorSelectorSettings({
  /// HLS rendition selection. See `audioHlsRenditionSelection` Block for details.
  final pulumi.Input<
    ChannelInputAttachmentInputSettingsAudioSelectorSelectorSettingsAudioHlsRenditionSelection?
  >?
  audioHlsRenditionSelection,

  /// Language selection. See `audioLanguageSelection` Block for details.
  final pulumi.Input<
    ChannelInputAttachmentInputSettingsAudioSelectorSelectorSettingsAudioLanguageSelection?
  >?
  audioLanguageSelection,

  /// PID selection. See `audioPidSelection` Block for details.
  final pulumi.Input<
    ChannelInputAttachmentInputSettingsAudioSelectorSelectorSettingsAudioPidSelection?
  >?
  audioPidSelection,

  /// Track selection. See `audioTrackSelection` Block for details.
  final pulumi.Input<
    ChannelInputAttachmentInputSettingsAudioSelectorSelectorSettingsAudioTrackSelection?
  >?
  audioTrackSelection,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audioHlsRenditionSelection':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelInputAttachmentInputSettingsAudioSelectorSelectorSettingsAudioHlsRenditionSelection,
            Map<String, dynamic>
          >(audioHlsRenditionSelection, (value) => value.toMap()),
      'audioLanguageSelection':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelInputAttachmentInputSettingsAudioSelectorSelectorSettingsAudioLanguageSelection,
            Map<String, dynamic>
          >(audioLanguageSelection, (value) => value.toMap()),
      'audioPidSelection':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelInputAttachmentInputSettingsAudioSelectorSelectorSettingsAudioPidSelection,
            Map<String, dynamic>
          >(audioPidSelection, (value) => value.toMap()),
      'audioTrackSelection':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelInputAttachmentInputSettingsAudioSelectorSelectorSettingsAudioTrackSelection,
            Map<String, dynamic>
          >(audioTrackSelection, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audioHlsRenditionSelection: pulumi.decodeOptionalObjectInput(
        map['audioHlsRenditionSelection'],
        ChannelInputAttachmentInputSettingsAudioSelectorSelectorSettingsAudioHlsRenditionSelection
            .fromMap,
      ),
      audioLanguageSelection: pulumi.decodeOptionalObjectInput(
        map['audioLanguageSelection'],
        ChannelInputAttachmentInputSettingsAudioSelectorSelectorSettingsAudioLanguageSelection
            .fromMap,
      ),
      audioPidSelection: pulumi.decodeOptionalObjectInput(
        map['audioPidSelection'],
        ChannelInputAttachmentInputSettingsAudioSelectorSelectorSettingsAudioPidSelection
            .fromMap,
      ),
      audioTrackSelection: pulumi.decodeOptionalObjectInput(
        map['audioTrackSelection'],
        ChannelInputAttachmentInputSettingsAudioSelectorSelectorSettingsAudioTrackSelection
            .fromMap,
      ),
    );
  }
}

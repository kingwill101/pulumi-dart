// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_input_attachment_automatic_input_failover_settings_failover_condition_failover_condition_settings_audio_silence_settings.dart';
import 'channel_input_attachment_automatic_input_failover_settings_failover_condition_failover_condition_settings_input_loss_settings.dart';
import 'channel_input_attachment_automatic_input_failover_settings_failover_condition_failover_condition_settings_video_black_settings.dart';

class const ChannelInputAttachmentAutomaticInputFailoverSettingsFailoverConditionFailoverConditionSettings({
  /// MediaLive fails over if the specified audio selector is silent for the specified period. See `audioSilenceSettings` Block for details.
  final pulumi.Input<
    ChannelInputAttachmentAutomaticInputFailoverSettingsFailoverConditionFailoverConditionSettingsAudioSilenceSettings?
  >?
  audioSilenceSettings,

  /// MediaLive fails over if content is not detected in this input for the specified period. See `inputLossSettings` Block for details.
  final pulumi.Input<
    ChannelInputAttachmentAutomaticInputFailoverSettingsFailoverConditionFailoverConditionSettingsInputLossSettings?
  >?
  inputLossSettings,

  /// MediaLive fails over if content is considered black for the specified period. See `videoBlackSettings` Block for details.
  final pulumi.Input<
    ChannelInputAttachmentAutomaticInputFailoverSettingsFailoverConditionFailoverConditionSettingsVideoBlackSettings?
  >?
  videoBlackSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audioSilenceSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelInputAttachmentAutomaticInputFailoverSettingsFailoverConditionFailoverConditionSettingsAudioSilenceSettings,
            Map<String, dynamic>
          >(audioSilenceSettings, (value) => value.toMap()),
      'inputLossSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelInputAttachmentAutomaticInputFailoverSettingsFailoverConditionFailoverConditionSettingsInputLossSettings,
            Map<String, dynamic>
          >(inputLossSettings, (value) => value.toMap()),
      'videoBlackSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelInputAttachmentAutomaticInputFailoverSettingsFailoverConditionFailoverConditionSettingsVideoBlackSettings,
            Map<String, dynamic>
          >(videoBlackSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audioSilenceSettings: pulumi.decodeOptionalObjectInput(
        map['audioSilenceSettings'],
        ChannelInputAttachmentAutomaticInputFailoverSettingsFailoverConditionFailoverConditionSettingsAudioSilenceSettings
            .fromMap,
      ),
      inputLossSettings: pulumi.decodeOptionalObjectInput(
        map['inputLossSettings'],
        ChannelInputAttachmentAutomaticInputFailoverSettingsFailoverConditionFailoverConditionSettingsInputLossSettings
            .fromMap,
      ),
      videoBlackSettings: pulumi.decodeOptionalObjectInput(
        map['videoBlackSettings'],
        ChannelInputAttachmentAutomaticInputFailoverSettingsFailoverConditionFailoverConditionSettingsVideoBlackSettings
            .fromMap,
      ),
    );
  }
}

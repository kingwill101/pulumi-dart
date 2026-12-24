// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_audio_description.dart';
import 'channel_encoder_settings_avail_blanking.dart';
import 'channel_encoder_settings_caption_description.dart';
import 'channel_encoder_settings_global_configuration.dart';
import 'channel_encoder_settings_motion_graphics_configuration.dart';
import 'channel_encoder_settings_nielsen_configuration.dart';
import 'channel_encoder_settings_output_group.dart';
import 'channel_encoder_settings_thumbnail_configuration.dart';
import 'channel_encoder_settings_timecode_config.dart';
import 'channel_encoder_settings_video_description.dart';

class const ChannelEncoderSettings({
  /// Audio descriptions for the channel. See `audioDescriptions` Block for details.
  final pulumi.Input<List<ChannelEncoderSettingsAudioDescription>?>?
  audioDescriptions,

  /// Settings for ad avail blanking. See `availBlanking` Block for details.
  final pulumi.Input<ChannelEncoderSettingsAvailBlanking?>? availBlanking,

  /// Caption descriptions for the channel. See `captionDescriptions` Block for details.
  final pulumi.Input<List<ChannelEncoderSettingsCaptionDescription>?>?
  captionDescriptions,

  /// Configuration settings that apply to the event as a whole. See `globalConfiguration` Block for details.
  final pulumi.Input<ChannelEncoderSettingsGlobalConfiguration?>?
  globalConfiguration,

  /// Settings for motion graphics. See `motionGraphicsConfiguration` Block for details.
  final pulumi.Input<ChannelEncoderSettingsMotionGraphicsConfiguration?>?
  motionGraphicsConfiguration,

  /// Nielsen configuration settings. See `nielsenConfiguration` Block for details.
  final pulumi.Input<ChannelEncoderSettingsNielsenConfiguration?>?
  nielsenConfiguration,

  /// Output groups for the channel. See `outputGroups` Block for details.
  required final pulumi.Input<List<ChannelEncoderSettingsOutputGroup>>
  outputGroups,

  /// Thumbnail configuration settings. See `thumbnailConfiguration` Block for details.
  final pulumi.Input<ChannelEncoderSettingsThumbnailConfiguration?>?
  thumbnailConfiguration,

  /// Settings used to acquire and adjust timecode information from inputs. See `timecodeConfig` Block for details.
  required final pulumi.Input<ChannelEncoderSettingsTimecodeConfig>
  timecodeConfig,

  /// Video descriptions for the channel. See `videoDescriptions` Block for details.
  final pulumi.Input<List<ChannelEncoderSettingsVideoDescription>?>?
  videoDescriptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audioDescriptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ChannelEncoderSettingsAudioDescription>,
            List<Map<String, dynamic>>
          >(
            audioDescriptions,
            (value) =>
                pulumi.Input.encodeList<
                  ChannelEncoderSettingsAudioDescription,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'availBlanking':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsAvailBlanking,
            Map<String, dynamic>
          >(availBlanking, (value) => value.toMap()),
      'captionDescriptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ChannelEncoderSettingsCaptionDescription>,
            List<Map<String, dynamic>>
          >(
            captionDescriptions,
            (value) =>
                pulumi.Input.encodeList<
                  ChannelEncoderSettingsCaptionDescription,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'globalConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsGlobalConfiguration,
            Map<String, dynamic>
          >(globalConfiguration, (value) => value.toMap()),
      'motionGraphicsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsMotionGraphicsConfiguration,
            Map<String, dynamic>
          >(motionGraphicsConfiguration, (value) => value.toMap()),
      'nielsenConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsNielsenConfiguration,
            Map<String, dynamic>
          >(nielsenConfiguration, (value) => value.toMap()),
      'outputGroups':
          pulumi.Input.mapInputValue<
            List<ChannelEncoderSettingsOutputGroup>,
            List<Map<String, dynamic>>
          >(
            outputGroups,
            (value) =>
                pulumi.Input.encodeList<
                  ChannelEncoderSettingsOutputGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'thumbnailConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsThumbnailConfiguration,
            Map<String, dynamic>
          >(thumbnailConfiguration, (value) => value.toMap()),
      'timecodeConfig':
          pulumi.Input.mapInputValue<
            ChannelEncoderSettingsTimecodeConfig,
            Map<String, dynamic>
          >(timecodeConfig, (value) => value.toMap()),
      'videoDescriptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ChannelEncoderSettingsVideoDescription>,
            List<Map<String, dynamic>>
          >(
            videoDescriptions,
            (value) =>
                pulumi.Input.encodeList<
                  ChannelEncoderSettingsVideoDescription,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audioDescriptions: pulumi.decodeOptionalInput(
        map['audioDescriptions'],
        (value) => pulumi.decodeObjectList(
          value,
          ChannelEncoderSettingsAudioDescription.fromMap,
        ),
      ),
      availBlanking: pulumi.decodeOptionalObjectInput(
        map['availBlanking'],
        ChannelEncoderSettingsAvailBlanking.fromMap,
      ),
      captionDescriptions: pulumi.decodeOptionalInput(
        map['captionDescriptions'],
        (value) => pulumi.decodeObjectList(
          value,
          ChannelEncoderSettingsCaptionDescription.fromMap,
        ),
      ),
      globalConfiguration: pulumi.decodeOptionalObjectInput(
        map['globalConfiguration'],
        ChannelEncoderSettingsGlobalConfiguration.fromMap,
      ),
      motionGraphicsConfiguration: pulumi.decodeOptionalObjectInput(
        map['motionGraphicsConfiguration'],
        ChannelEncoderSettingsMotionGraphicsConfiguration.fromMap,
      ),
      nielsenConfiguration: pulumi.decodeOptionalObjectInput(
        map['nielsenConfiguration'],
        ChannelEncoderSettingsNielsenConfiguration.fromMap,
      ),
      outputGroups: pulumi.decodeInput(
        map['outputGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          ChannelEncoderSettingsOutputGroup.fromMap,
        ),
      ),
      thumbnailConfiguration: pulumi.decodeOptionalObjectInput(
        map['thumbnailConfiguration'],
        ChannelEncoderSettingsThumbnailConfiguration.fromMap,
      ),
      timecodeConfig: pulumi.decodeObjectInput(
        map['timecodeConfig'],
        ChannelEncoderSettingsTimecodeConfig.fromMap,
      ),
      videoDescriptions: pulumi.decodeOptionalInput(
        map['videoDescriptions'],
        (value) => pulumi.decodeObjectList(
          value,
          ChannelEncoderSettingsVideoDescription.fromMap,
        ),
      ),
    );
  }
}

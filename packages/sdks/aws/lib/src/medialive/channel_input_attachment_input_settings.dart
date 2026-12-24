// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_input_attachment_input_settings_audio_selector.dart';
import 'channel_input_attachment_input_settings_caption_selector.dart';
import 'channel_input_attachment_input_settings_network_input_settings.dart';
import 'channel_input_attachment_input_settings_video_selector.dart';

class const ChannelInputAttachmentInputSettings({
  /// Select the audio stream to decode for inputs that have multiple. See `audioSelector` Block for details.
  final pulumi.Input<List<ChannelInputAttachmentInputSettingsAudioSelector>?>?
  audioSelectors,

  /// Select the caption input to use for inputs that have multiple available. See `captionSelector` Block for details.
  final pulumi.Input<List<ChannelInputAttachmentInputSettingsCaptionSelector>?>?
  captionSelectors,

  /// Whether to enable the deblock filter when filtering.
  final pulumi.Input<String?>? deblockFilter,

  /// Whether to enable the denoise filter when filtering.
  final pulumi.Input<String?>? denoiseFilter,

  /// Magnitude of filtering from 1 (minimal) to 5 (strongest).
  final pulumi.Input<int?>? filterStrength,

  /// Turns on the filter for the input.
  final pulumi.Input<String?>? inputFilter,

  /// Input settings. See `networkInputSettings` Block for details.
  final pulumi.Input<ChannelInputAttachmentInputSettingsNetworkInputSettings?>?
  networkInputSettings,

  /// PID from which to read SCTE-35 messages.
  final pulumi.Input<int?>? scte35Pid,

  /// Whether to extract applicable ancillary data from a SMPTE-2038 source in the input.
  final pulumi.Input<String?>? smpte2038DataPreference,

  /// Loop input if it is a file.
  final pulumi.Input<String?>? sourceEndBehavior,

  /// Information about one video to extract from the input. See `videoSelector` Block for details.
  final pulumi.Input<ChannelInputAttachmentInputSettingsVideoSelector?>?
  videoSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audioSelectors':
          ?pulumi.Input.mapOptionalInputValue<
            List<ChannelInputAttachmentInputSettingsAudioSelector>,
            List<Map<String, dynamic>>
          >(
            audioSelectors,
            (value) =>
                pulumi.Input.encodeList<
                  ChannelInputAttachmentInputSettingsAudioSelector,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'captionSelectors':
          ?pulumi.Input.mapOptionalInputValue<
            List<ChannelInputAttachmentInputSettingsCaptionSelector>,
            List<Map<String, dynamic>>
          >(
            captionSelectors,
            (value) =>
                pulumi.Input.encodeList<
                  ChannelInputAttachmentInputSettingsCaptionSelector,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deblockFilter': ?deblockFilter,
      'denoiseFilter': ?denoiseFilter,
      'filterStrength': ?filterStrength,
      'inputFilter': ?inputFilter,
      'networkInputSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelInputAttachmentInputSettingsNetworkInputSettings,
            Map<String, dynamic>
          >(networkInputSettings, (value) => value.toMap()),
      'scte35Pid': ?scte35Pid,
      'smpte2038DataPreference': ?smpte2038DataPreference,
      'sourceEndBehavior': ?sourceEndBehavior,
      'videoSelector':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelInputAttachmentInputSettingsVideoSelector,
            Map<String, dynamic>
          >(videoSelector, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audioSelectors: pulumi.decodeOptionalInput(
        map['audioSelectors'],
        (value) => pulumi.decodeObjectList(
          value,
          ChannelInputAttachmentInputSettingsAudioSelector.fromMap,
        ),
      ),
      captionSelectors: pulumi.decodeOptionalInput(
        map['captionSelectors'],
        (value) => pulumi.decodeObjectList(
          value,
          ChannelInputAttachmentInputSettingsCaptionSelector.fromMap,
        ),
      ),
      deblockFilter: pulumi.decodeOptionalInput(
        map['deblockFilter'],
        pulumi.decodeString,
      ),
      denoiseFilter: pulumi.decodeOptionalInput(
        map['denoiseFilter'],
        pulumi.decodeString,
      ),
      filterStrength: pulumi.decodeOptionalInput(
        map['filterStrength'],
        pulumi.decodeInt,
      ),
      inputFilter: pulumi.decodeOptionalInput(
        map['inputFilter'],
        pulumi.decodeString,
      ),
      networkInputSettings: pulumi.decodeOptionalObjectInput(
        map['networkInputSettings'],
        ChannelInputAttachmentInputSettingsNetworkInputSettings.fromMap,
      ),
      scte35Pid: pulumi.decodeOptionalInput(map['scte35Pid'], pulumi.decodeInt),
      smpte2038DataPreference: pulumi.decodeOptionalInput(
        map['smpte2038DataPreference'],
        pulumi.decodeString,
      ),
      sourceEndBehavior: pulumi.decodeOptionalInput(
        map['sourceEndBehavior'],
        pulumi.decodeString,
      ),
      videoSelector: pulumi.decodeOptionalObjectInput(
        map['videoSelector'],
        ChannelInputAttachmentInputSettingsVideoSelector.fromMap,
      ),
    );
  }
}

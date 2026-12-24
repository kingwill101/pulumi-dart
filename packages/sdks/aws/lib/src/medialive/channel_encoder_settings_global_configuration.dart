// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_global_configuration_input_loss_behavior.dart';

class const ChannelEncoderSettingsGlobalConfiguration({
  /// Value to set the initial audio gain for the live event.
  final pulumi.Input<int?>? initialAudioGain,

  /// Action to take when the current input completes. When `switchAndLoopInputs` is configured, the encoder restarts at the beginning of the first input. When `none` is configured, the encoder transcodes black, a solid color, or a user-specified slate image per the input loss behavior configuration until the next input switch occurs, which is controlled through the Channel Schedule API.
  final pulumi.Input<String?>? inputEndAction,

  /// Settings for system actions when input is lost. See `inputLossBehavior` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsGlobalConfigurationInputLossBehavior?
  >?
  inputLossBehavior,

  /// How MediaLive pipelines are synchronized. `PIPELINE_LOCKING` attempts to synchronize the output of each pipeline to the other. `EPOCH_LOCKING` attempts to synchronize the output of each pipeline to the Unix epoch.
  final pulumi.Input<String?>? outputLockingMode,

  /// Whether the rate of frames emitted by the live encoder is paced by its system clock, which optionally may be locked to another source via NTP, or locked to the clock of the input source.
  final pulumi.Input<String?>? outputTimingSource,

  /// Adjusts the video input buffer for streams with very low video framerates. This is commonly set to enabled for music channels with less than one video frame per second.
  final pulumi.Input<String?>? supportLowFramerateInputs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'initialAudioGain': ?initialAudioGain,
      'inputEndAction': ?inputEndAction,
      'inputLossBehavior':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsGlobalConfigurationInputLossBehavior,
            Map<String, dynamic>
          >(inputLossBehavior, (value) => value.toMap()),
      'outputLockingMode': ?outputLockingMode,
      'outputTimingSource': ?outputTimingSource,
      'supportLowFramerateInputs': ?supportLowFramerateInputs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      initialAudioGain: pulumi.decodeOptionalInput(
        map['initialAudioGain'],
        pulumi.decodeInt,
      ),
      inputEndAction: pulumi.decodeOptionalInput(
        map['inputEndAction'],
        pulumi.decodeString,
      ),
      inputLossBehavior: pulumi.decodeOptionalObjectInput(
        map['inputLossBehavior'],
        ChannelEncoderSettingsGlobalConfigurationInputLossBehavior.fromMap,
      ),
      outputLockingMode: pulumi.decodeOptionalInput(
        map['outputLockingMode'],
        pulumi.decodeString,
      ),
      outputTimingSource: pulumi.decodeOptionalInput(
        map['outputTimingSource'],
        pulumi.decodeString,
      ),
      supportLowFramerateInputs: pulumi.decodeOptionalInput(
        map['supportLowFramerateInputs'],
        pulumi.decodeString,
      ),
    );
  }
}

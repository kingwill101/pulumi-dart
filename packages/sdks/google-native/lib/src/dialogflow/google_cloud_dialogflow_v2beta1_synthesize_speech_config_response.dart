// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2beta1_voice_selection_params_response.dart';

/// Configuration of how speech should be synthesized.
class const GoogleCloudDialogflowV2beta1SynthesizeSpeechConfigResponse({
  /// Optional. An identifier which selects 'audio effects' profiles that are applied on (post synthesized) text to speech. Effects are applied on top of each other in the order they are given.
  required final pulumi.Input<List<String>> effectsProfileId,

  /// Optional. Speaking pitch, in the range [-20.0, 20.0]. 20 means increase 20 semitones from the original pitch. -20 means decrease 20 semitones from the original pitch.
  required final pulumi.Input<double> pitch,

  /// Optional. Speaking rate/speed, in the range [0.25, 4.0]. 1.0 is the normal native speed supported by the specific voice. 2.0 is twice as fast, and 0.5 is half as fast. If unset(0.0), defaults to the native 1.0 speed. Any other values &lt; 0.25 or &gt; 4.0 will return an error.
  required final pulumi.Input<double> speakingRate,

  /// Optional. The desired voice of the synthesized audio.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1VoiceSelectionParamsResponse
  >
  voice,

  /// Optional. Volume gain (in dB) of the normal native volume supported by the specific voice, in the range [-96.0, 16.0]. If unset, or set to a value of 0.0 (dB), will play at normal native signal amplitude. A value of -6.0 (dB) will play at approximately half the amplitude of the normal native signal amplitude. A value of +6.0 (dB) will play at approximately twice the amplitude of the normal native signal amplitude. We strongly recommend not to exceed +10 (dB) as there's usually no effective increase in loudness for any value greater than that.
  required final pulumi.Input<double> volumeGainDb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'effectsProfileId': effectsProfileId,
      'pitch': pitch,
      'speakingRate': speakingRate,
      'voice':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1VoiceSelectionParamsResponse,
            Map<String, dynamic>
          >(voice, (value) => value.toMap()),
      'volumeGainDb': volumeGainDb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      effectsProfileId: pulumi.decodeInput(
        map['effectsProfileId'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      pitch: pulumi.decodeInput(map['pitch'], pulumi.decodeNumber),
      speakingRate: pulumi.decodeInput(
        map['speakingRate'],
        pulumi.decodeNumber,
      ),
      voice: pulumi.decodeObjectInput(
        map['voice'],
        GoogleCloudDialogflowV2beta1VoiceSelectionParamsResponse.fromMap,
      ),
      volumeGainDb: pulumi.decodeInput(
        map['volumeGainDb'],
        pulumi.decodeNumber,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'conversation_profile_tts_config_voice.dart';

class const ConversationProfileTtsConfig({
  /// An identifier which selects 'audio effects' profiles that are applied on (post synthesized) text to speech. Effects are applied on top of each other in the order they are given.
  final pulumi.Input<List<String>?>? effectsProfileIds,

  /// Speaking pitch, in the range [-20.0, 20.0]. 20 means increase 20 semitones from the original pitch. -20 means decrease 20 semitones from the original pitch.
  final pulumi.Input<double?>? pitch,

  /// Speaking rate/speed, in the range [0.25, 4.0].
  final pulumi.Input<double?>? speakingRate,

  /// The desired voice of the synthesized audio.
  /// Structure is documented below.
  final pulumi.Input<ConversationProfileTtsConfigVoice?>? voice,

  /// Volume gain (in dB) of the normal native volume supported by the specific voice.
  final pulumi.Input<double?>? volumeGainDb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'effectsProfileIds': ?effectsProfileIds,
      'pitch': ?pitch,
      'speakingRate': ?speakingRate,
      'voice':
          ?pulumi.Input.mapOptionalInputValue<
            ConversationProfileTtsConfigVoice,
            Map<String, dynamic>
          >(voice, (value) => value.toMap()),
      'volumeGainDb': ?volumeGainDb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      effectsProfileIds: pulumi.decodeOptionalInput(
        map['effectsProfileIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      pitch: pulumi.decodeOptionalInput(map['pitch'], pulumi.decodeNumber),
      speakingRate: pulumi.decodeOptionalInput(
        map['speakingRate'],
        pulumi.decodeNumber,
      ),
      voice: pulumi.decodeOptionalObjectInput(
        map['voice'],
        ConversationProfileTtsConfigVoice.fromMap,
      ),
      volumeGainDb: pulumi.decodeOptionalInput(
        map['volumeGainDb'],
        pulumi.decodeNumber,
      ),
    );
  }
}

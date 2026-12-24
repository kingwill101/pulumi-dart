// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppAudioProcessingConfigCustomVoiceSample({
  /// Consent audio for voice cloning.
  final pulumi.Input<String?>? consentAudioGcsUri,

  /// The user-defined name for the custom voice sample.
  final pulumi.Input<String?>? name,

  /// Text for synthesizing preview audio for custom voice.
  final pulumi.Input<String?>? previewText,

  /// Natural language instructions for voice style, tone, pacing, or
  /// pronunciation.
  final pulumi.Input<String?>? voiceInstruction,

  /// The Cloud Storage URI to the audio sample for voice cloning. The
  /// audio sample should be a mono-channel, 24kHz WAV file.
  final pulumi.Input<String?>? voiceSampleGcsUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consentAudioGcsUri': ?consentAudioGcsUri,
      'name': ?name,
      'previewText': ?previewText,
      'voiceInstruction': ?voiceInstruction,
      'voiceSampleGcsUri': ?voiceSampleGcsUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consentAudioGcsUri: pulumi.decodeOptionalInput(
        map['consentAudioGcsUri'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      previewText: pulumi.decodeOptionalInput(
        map['previewText'],
        pulumi.decodeString,
      ),
      voiceInstruction: pulumi.decodeOptionalInput(
        map['voiceInstruction'],
        pulumi.decodeString,
      ),
      voiceSampleGcsUri: pulumi.decodeOptionalInput(
        map['voiceSampleGcsUri'],
        pulumi.decodeString,
      ),
    );
  }
}

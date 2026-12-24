// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConversationProfileSttConfigGeminiAsrConfig({
  /// End of speech sensitivity.
  /// Possible values are: `END_SENSITIVITY_HIGH`, `END_SENSITIVITY_LOW`.
  final pulumi.Input<String?>? endOfSpeechSensitivity,

  /// The Gemini ASR model ID used for transcription. This value overrides the default model ID configured on the server.
  final pulumi.Input<String?>? modelId,

  /// The required duration of detected speech before start-of-speech is committed.
  final pulumi.Input<int?>? prefixPaddingMs,

  /// The required duration of detected silence (or non-speech) before end-of-speech is committed.
  final pulumi.Input<int?>? silenceDurationMs,

  /// Start of speech sensitivity.
  /// Possible values are: `START_SENSITIVITY_HIGH`, `START_SENSITIVITY_LOW`.
  final pulumi.Input<String?>? startOfSpeechSensitivity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endOfSpeechSensitivity': ?endOfSpeechSensitivity,
      'modelId': ?modelId,
      'prefixPaddingMs': ?prefixPaddingMs,
      'silenceDurationMs': ?silenceDurationMs,
      'startOfSpeechSensitivity': ?startOfSpeechSensitivity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endOfSpeechSensitivity: pulumi.decodeOptionalInput(
        map['endOfSpeechSensitivity'],
        pulumi.decodeString,
      ),
      modelId: pulumi.decodeOptionalInput(map['modelId'], pulumi.decodeString),
      prefixPaddingMs: pulumi.decodeOptionalInput(
        map['prefixPaddingMs'],
        pulumi.decodeInt,
      ),
      silenceDurationMs: pulumi.decodeOptionalInput(
        map['silenceDurationMs'],
        pulumi.decodeInt,
      ),
      startOfSpeechSensitivity: pulumi.decodeOptionalInput(
        map['startOfSpeechSensitivity'],
        pulumi.decodeString,
      ),
    );
  }
}

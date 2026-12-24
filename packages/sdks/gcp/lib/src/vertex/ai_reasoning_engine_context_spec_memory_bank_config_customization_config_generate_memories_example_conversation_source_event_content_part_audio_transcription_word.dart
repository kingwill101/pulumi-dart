// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigGenerateMemoriesExampleConversationSourceEventContentPartAudioTranscriptionWord({
  /// End offset in time of the word relative to the start of the audio.
  final pulumi.Input<String?>? endOffset,

  /// Start offset in time of the word relative to the start of the audio.
  final pulumi.Input<String?>? startOffset,

  /// Transcript of the word.
  required final pulumi.Input<String> word,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endOffset': ?endOffset,
      'startOffset': ?startOffset,
      'word': word,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endOffset: pulumi.decodeOptionalInput(
        map['endOffset'],
        pulumi.decodeString,
      ),
      startOffset: pulumi.decodeOptionalInput(
        map['startOffset'],
        pulumi.decodeString,
      ),
      word: pulumi.decodeInput(map['word'], pulumi.decodeString),
    );
  }
}

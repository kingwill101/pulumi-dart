// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_reasoning_engine_context_spec_memory_bank_config_customization_config_generate_memories_example_conversation_source_event_content_part_audio_transcription_word.dart';

class const AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigGenerateMemoriesExampleConversationSourceEventContentPartAudioTranscription({
  /// A label identifying the speaker of this audio segment (e.g. spk_1, spk_2). Present when diarization is set.
  final pulumi.Input<String?>? speakerLabel,

  /// The transcription text of this audio segment.
  required final pulumi.Input<String> text,

  /// Detailed word-level transcriptions and timing details. Present when wordTimestamp is set.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigGenerateMemoriesExampleConversationSourceEventContentPartAudioTranscriptionWord
    >?
  >?
  words,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'speakerLabel': ?speakerLabel,
      'text': text,
      'words':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigGenerateMemoriesExampleConversationSourceEventContentPartAudioTranscriptionWord
            >,
            List<Map<String, dynamic>>
          >(
            words,
            (value) =>
                pulumi.Input.encodeList<
                  AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigGenerateMemoriesExampleConversationSourceEventContentPartAudioTranscriptionWord,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      speakerLabel: pulumi.decodeOptionalInput(
        map['speakerLabel'],
        pulumi.decodeString,
      ),
      text: pulumi.decodeInput(map['text'], pulumi.decodeString),
      words: pulumi.decodeOptionalInput(
        map['words'],
        (value) => pulumi.decodeObjectList(
          value,
          AiReasoningEngineContextSpecMemoryBankConfigCustomizationConfigGenerateMemoriesExampleConversationSourceEventContentPartAudioTranscriptionWord
              .fromMap,
        ),
      ),
    );
  }
}

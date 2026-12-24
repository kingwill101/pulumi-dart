// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'generator_summarization_context_few_shot_example_conversation_context_message_entry.dart';

class const GeneratorSummarizationContextFewShotExampleConversationContext({
  /// Optional. List of message transcripts in the conversation.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      GeneratorSummarizationContextFewShotExampleConversationContextMessageEntry
    >?
  >?
  messageEntries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'messageEntries':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              GeneratorSummarizationContextFewShotExampleConversationContextMessageEntry
            >,
            List<Map<String, dynamic>>
          >(
            messageEntries,
            (value) =>
                pulumi.Input.encodeList<
                  GeneratorSummarizationContextFewShotExampleConversationContextMessageEntry,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      messageEntries: pulumi.decodeOptionalInput(
        map['messageEntries'],
        (value) => pulumi.decodeObjectList(
          value,
          GeneratorSummarizationContextFewShotExampleConversationContextMessageEntry
              .fromMap,
        ),
      ),
    );
  }
}

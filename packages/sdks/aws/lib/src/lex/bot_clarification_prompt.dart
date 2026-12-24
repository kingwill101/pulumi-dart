// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bot_clarification_prompt_message.dart';

class const BotClarificationPrompt({
  /// The number of times to prompt the user for information.
  required final pulumi.Input<int> maxAttempts,
  required final pulumi.Input<List<BotClarificationPromptMessage>> messages,
  final pulumi.Input<String?>? responseCard,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxAttempts': maxAttempts,
      'messages':
          pulumi.Input.mapInputValue<
            List<BotClarificationPromptMessage>,
            List<Map<String, dynamic>>
          >(
            messages,
            (value) =>
                pulumi.Input.encodeList<
                  BotClarificationPromptMessage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'responseCard': ?responseCard,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxAttempts: pulumi.decodeInput(map['maxAttempts'], pulumi.decodeInt),
      messages: pulumi.decodeInput(
        map['messages'],
        (value) => pulumi.decodeObjectList(
          value,
          BotClarificationPromptMessage.fromMap,
        ),
      ),
      responseCard: pulumi.decodeOptionalInput(
        map['responseCard'],
        pulumi.decodeString,
      ),
    );
  }
}

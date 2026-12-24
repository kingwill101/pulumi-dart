// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'intent_confirmation_prompt_message.dart';

class const IntentConfirmationPrompt({
  /// The number of times to prompt the user for information. Must be a number between 1 and 5 (inclusive).
  required final pulumi.Input<int> maxAttempts,
  required final pulumi.Input<List<IntentConfirmationPromptMessage>> messages,
  final pulumi.Input<String?>? responseCard,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxAttempts': maxAttempts,
      'messages':
          pulumi.Input.mapInputValue<
            List<IntentConfirmationPromptMessage>,
            List<Map<String, dynamic>>
          >(
            messages,
            (value) =>
                pulumi.Input.encodeList<
                  IntentConfirmationPromptMessage,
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
          IntentConfirmationPromptMessage.fromMap,
        ),
      ),
      responseCard: pulumi.decodeOptionalInput(
        map['responseCard'],
        pulumi.decodeString,
      ),
    );
  }
}

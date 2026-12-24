// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'intent_follow_up_prompt_prompt.dart';
import 'intent_follow_up_prompt_rejection_statement.dart';

class const IntentFollowUpPrompt({
  /// Prompts for information from the user. Attributes are documented under prompt.
  required final pulumi.Input<IntentFollowUpPromptPrompt> prompt,

  /// If the user answers "no" to the question defined in the prompt field,
  /// Amazon Lex responds with this statement to acknowledge that the intent was canceled. Attributes are
  /// documented below under statement.
  required final pulumi.Input<IntentFollowUpPromptRejectionStatement>
  rejectionStatement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'prompt':
          pulumi.Input.mapInputValue<
            IntentFollowUpPromptPrompt,
            Map<String, dynamic>
          >(prompt, (value) => value.toMap()),
      'rejectionStatement':
          pulumi.Input.mapInputValue<
            IntentFollowUpPromptRejectionStatement,
            Map<String, dynamic>
          >(rejectionStatement, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      prompt: pulumi.decodeObjectInput(
        map['prompt'],
        IntentFollowUpPromptPrompt.fromMap,
      ),
      rejectionStatement: pulumi.decodeObjectInput(
        map['rejectionStatement'],
        IntentFollowUpPromptRejectionStatement.fromMap,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'intent_follow_up_prompt_rejection_statement_message.dart';

class const IntentFollowUpPromptRejectionStatement({
  required final pulumi.Input<
    List<IntentFollowUpPromptRejectionStatementMessage>
  >
  messages,
  final pulumi.Input<String?>? responseCard,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'messages':
          pulumi.Input.mapInputValue<
            List<IntentFollowUpPromptRejectionStatementMessage>,
            List<Map<String, dynamic>>
          >(
            messages,
            (value) =>
                pulumi.Input.encodeList<
                  IntentFollowUpPromptRejectionStatementMessage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'responseCard': ?responseCard,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      messages: pulumi.decodeInput(
        map['messages'],
        (value) => pulumi.decodeObjectList(
          value,
          IntentFollowUpPromptRejectionStatementMessage.fromMap,
        ),
      ),
      responseCard: pulumi.decodeOptionalInput(
        map['responseCard'],
        pulumi.decodeString,
      ),
    );
  }
}

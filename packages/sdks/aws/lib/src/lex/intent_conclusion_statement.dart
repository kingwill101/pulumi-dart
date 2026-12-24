// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'intent_conclusion_statement_message.dart';

class const IntentConclusionStatement({
  required final pulumi.Input<List<IntentConclusionStatementMessage>> messages,
  final pulumi.Input<String?>? responseCard,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'messages':
          pulumi.Input.mapInputValue<
            List<IntentConclusionStatementMessage>,
            List<Map<String, dynamic>>
          >(
            messages,
            (value) =>
                pulumi.Input.encodeList<
                  IntentConclusionStatementMessage,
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
          IntentConclusionStatementMessage.fromMap,
        ),
      ),
      responseCard: pulumi.decodeOptionalInput(
        map['responseCard'],
        pulumi.decodeString,
      ),
    );
  }
}

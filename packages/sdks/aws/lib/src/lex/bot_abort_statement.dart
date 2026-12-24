// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bot_abort_statement_message.dart';

class const BotAbortStatement({
  required final pulumi.Input<List<BotAbortStatementMessage>> messages,
  final pulumi.Input<String?>? responseCard,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'messages':
          pulumi.Input.mapInputValue<
            List<BotAbortStatementMessage>,
            List<Map<String, dynamic>>
          >(
            messages,
            (value) =>
                pulumi.Input.encodeList<
                  BotAbortStatementMessage,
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
        (value) =>
            pulumi.decodeObjectList(value, BotAbortStatementMessage.fromMap),
      ),
      responseCard: pulumi.decodeOptionalInput(
        map['responseCard'],
        pulumi.decodeString,
      ),
    );
  }
}

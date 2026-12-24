// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'guardrail_action_generative_answer.dart';
import 'guardrail_action_respond_immediately.dart';
import 'guardrail_action_transfer_agent.dart';

class const GuardrailAction({
  /// The agent will immediately respond with a generative answer.
  /// Structure is documented below.
  final pulumi.Input<GuardrailActionGenerativeAnswer?>? generativeAnswer,

  /// The agent will immediately respond with a preconfigured response.
  /// Structure is documented below.
  final pulumi.Input<GuardrailActionRespondImmediately?>? respondImmediately,

  /// The agent will transfer the conversation to a different agent.
  /// Structure is documented below.
  final pulumi.Input<GuardrailActionTransferAgent?>? transferAgent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'generativeAnswer':
          ?pulumi.Input.mapOptionalInputValue<
            GuardrailActionGenerativeAnswer,
            Map<String, dynamic>
          >(generativeAnswer, (value) => value.toMap()),
      'respondImmediately':
          ?pulumi.Input.mapOptionalInputValue<
            GuardrailActionRespondImmediately,
            Map<String, dynamic>
          >(respondImmediately, (value) => value.toMap()),
      'transferAgent':
          ?pulumi.Input.mapOptionalInputValue<
            GuardrailActionTransferAgent,
            Map<String, dynamic>
          >(transferAgent, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      generativeAnswer: pulumi.decodeOptionalObjectInput(
        map['generativeAnswer'],
        GuardrailActionGenerativeAnswer.fromMap,
      ),
      respondImmediately: pulumi.decodeOptionalObjectInput(
        map['respondImmediately'],
        GuardrailActionRespondImmediately.fromMap,
      ),
      transferAgent: pulumi.decodeOptionalObjectInput(
        map['transferAgent'],
        GuardrailActionTransferAgent.fromMap,
      ),
    );
  }
}

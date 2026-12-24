// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'evaluation_golden_turn_step_expectation_agent_response.dart';
import 'evaluation_golden_turn_step_expectation_agent_transfer.dart';
import 'evaluation_golden_turn_step_expectation_mock_tool_response.dart';
import 'evaluation_golden_turn_step_expectation_tool_call.dart';
import 'evaluation_golden_turn_step_expectation_tool_response.dart';
import 'evaluation_golden_turn_step_expectation_updated_variables.dart';

class const EvaluationGoldenTurnStepExpectation({
  /// Expectation on agent response.
  /// Structure is documented below.
  final pulumi.Input<EvaluationGoldenTurnStepExpectationAgentResponse?>?
  agentResponse,

  /// Expectation on agent transfer.
  /// Structure is documented below.
  final pulumi.Input<EvaluationGoldenTurnStepExpectationAgentTransfer?>?
  agentTransfer,

  /// A mock response to provide if a tool is called.
  /// Structure is documented below.
  final pulumi.Input<EvaluationGoldenTurnStepExpectationMockToolResponse?>?
  mockToolResponse,

  /// A note describing the expectation.
  final pulumi.Input<String?>? note,

  /// Expectation on tool call.
  /// Structure is documented below.
  final pulumi.Input<EvaluationGoldenTurnStepExpectationToolCall?>? toolCall,

  /// Expectation on tool response.
  /// Structure is documented below.
  final pulumi.Input<EvaluationGoldenTurnStepExpectationToolResponse?>?
  toolResponse,

  /// Expectation on updated variables.
  /// Structure is documented below.
  final pulumi.Input<EvaluationGoldenTurnStepExpectationUpdatedVariables?>?
  updatedVariables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentResponse':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationGoldenTurnStepExpectationAgentResponse,
            Map<String, dynamic>
          >(agentResponse, (value) => value.toMap()),
      'agentTransfer':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationGoldenTurnStepExpectationAgentTransfer,
            Map<String, dynamic>
          >(agentTransfer, (value) => value.toMap()),
      'mockToolResponse':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationGoldenTurnStepExpectationMockToolResponse,
            Map<String, dynamic>
          >(mockToolResponse, (value) => value.toMap()),
      'note': ?note,
      'toolCall':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationGoldenTurnStepExpectationToolCall,
            Map<String, dynamic>
          >(toolCall, (value) => value.toMap()),
      'toolResponse':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationGoldenTurnStepExpectationToolResponse,
            Map<String, dynamic>
          >(toolResponse, (value) => value.toMap()),
      'updatedVariables':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationGoldenTurnStepExpectationUpdatedVariables,
            Map<String, dynamic>
          >(updatedVariables, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentResponse: pulumi.decodeOptionalObjectInput(
        map['agentResponse'],
        EvaluationGoldenTurnStepExpectationAgentResponse.fromMap,
      ),
      agentTransfer: pulumi.decodeOptionalObjectInput(
        map['agentTransfer'],
        EvaluationGoldenTurnStepExpectationAgentTransfer.fromMap,
      ),
      mockToolResponse: pulumi.decodeOptionalObjectInput(
        map['mockToolResponse'],
        EvaluationGoldenTurnStepExpectationMockToolResponse.fromMap,
      ),
      note: pulumi.decodeOptionalInput(map['note'], pulumi.decodeString),
      toolCall: pulumi.decodeOptionalObjectInput(
        map['toolCall'],
        EvaluationGoldenTurnStepExpectationToolCall.fromMap,
      ),
      toolResponse: pulumi.decodeOptionalObjectInput(
        map['toolResponse'],
        EvaluationGoldenTurnStepExpectationToolResponse.fromMap,
      ),
      updatedVariables: pulumi.decodeOptionalObjectInput(
        map['updatedVariables'],
        EvaluationGoldenTurnStepExpectationUpdatedVariables.fromMap,
      ),
    );
  }
}

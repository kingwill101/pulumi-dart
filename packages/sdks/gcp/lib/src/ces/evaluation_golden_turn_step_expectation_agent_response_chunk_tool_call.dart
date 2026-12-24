// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'evaluation_golden_turn_step_expectation_agent_response_chunk_tool_call_toolset_tool.dart';

class const EvaluationGoldenTurnStepExpectationAgentResponseChunkToolCall({
  /// The input parameters and values for the tool in JSON object format.
  final pulumi.Input<Map<String, String>?>? args,

  /// (Output)
  /// Display name of the tool.
  final pulumi.Input<String?>? displayName,

  /// The unique identifier of the tool call.
  final pulumi.Input<String?>? id,

  /// The resource name of the tool.
  final pulumi.Input<String?>? tool,

  /// A tool that is created from a toolset.
  /// Structure is documented below.
  final pulumi.Input<
    EvaluationGoldenTurnStepExpectationAgentResponseChunkToolCallToolsetTool?
  >?
  toolsetTool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': ?args,
      'displayName': ?displayName,
      'id': ?id,
      'tool': ?tool,
      'toolsetTool':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationGoldenTurnStepExpectationAgentResponseChunkToolCallToolsetTool,
            Map<String, dynamic>
          >(toolsetTool, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      args: pulumi.decodeOptionalInput(
        map['args'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      tool: pulumi.decodeOptionalInput(map['tool'], pulumi.decodeString),
      toolsetTool: pulumi.decodeOptionalObjectInput(
        map['toolsetTool'],
        EvaluationGoldenTurnStepExpectationAgentResponseChunkToolCallToolsetTool
            .fromMap,
      ),
    );
  }
}

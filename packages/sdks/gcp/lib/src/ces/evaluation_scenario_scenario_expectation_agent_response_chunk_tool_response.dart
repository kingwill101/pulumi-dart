// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'evaluation_scenario_scenario_expectation_agent_response_chunk_tool_response_toolset_tool.dart';

class const EvaluationScenarioScenarioExpectationAgentResponseChunkToolResponse({
  /// (Output)
  /// Display name of the tool.
  final pulumi.Input<String?>? displayName,

  /// The matching ID of the tool call the response is for.
  final pulumi.Input<String?>? id,

  /// The tool execution result in JSON object format.
  final pulumi.Input<Map<String, String>?>? response,

  /// The resource name of the tool.
  final pulumi.Input<String?>? tool,

  /// A tool that is created from a toolset.
  /// Structure is documented below.
  final pulumi.Input<
    EvaluationScenarioScenarioExpectationAgentResponseChunkToolResponseToolsetTool?
  >?
  toolsetTool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'id': ?id,
      'response': ?response,
      'tool': ?tool,
      'toolsetTool':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationScenarioScenarioExpectationAgentResponseChunkToolResponseToolsetTool,
            Map<String, dynamic>
          >(toolsetTool, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      response: pulumi.decodeOptionalInput(
        map['response'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tool: pulumi.decodeOptionalInput(map['tool'], pulumi.decodeString),
      toolsetTool: pulumi.decodeOptionalObjectInput(
        map['toolsetTool'],
        EvaluationScenarioScenarioExpectationAgentResponseChunkToolResponseToolsetTool
            .fromMap,
      ),
    );
  }
}

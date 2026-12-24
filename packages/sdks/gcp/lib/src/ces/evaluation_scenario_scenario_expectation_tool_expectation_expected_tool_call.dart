// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'evaluation_scenario_scenario_expectation_tool_expectation_expected_tool_call_toolset_tool.dart';

class const EvaluationScenarioScenarioExpectationToolExpectationExpectedToolCall({
  /// The input parameters and values for the tool in JSON object format.
  final pulumi.Input<Map<String, String>?>? args,

  /// (Output)
  /// Output only. Display name of the tool.
  final pulumi.Input<String?>? displayName,

  /// Optional. The unique identifier of the tool call.
  final pulumi.Input<String?>? id,

  /// Name of the tool.
  final pulumi.Input<String?>? tool,

  /// The toolset tool.
  /// Structure is documented below.
  final pulumi.Input<
    EvaluationScenarioScenarioExpectationToolExpectationExpectedToolCallToolsetTool?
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
            EvaluationScenarioScenarioExpectationToolExpectationExpectedToolCallToolsetTool,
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
        EvaluationScenarioScenarioExpectationToolExpectationExpectedToolCallToolsetTool
            .fromMap,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'evaluation_scenario_scenario_expectation_tool_expectation_expected_tool_call.dart';
import 'evaluation_scenario_scenario_expectation_tool_expectation_mock_tool_response.dart';

class const EvaluationScenarioScenarioExpectationToolExpectation({
  /// Expected tool call.
  /// Structure is documented below.
  final pulumi.Input<
    EvaluationScenarioScenarioExpectationToolExpectationExpectedToolCall?
  >?
  expectedToolCall,

  /// Mock tool response.
  /// Structure is documented below.
  final pulumi.Input<
    EvaluationScenarioScenarioExpectationToolExpectationMockToolResponse?
  >?
  mockToolResponse,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expectedToolCall':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationScenarioScenarioExpectationToolExpectationExpectedToolCall,
            Map<String, dynamic>
          >(expectedToolCall, (value) => value.toMap()),
      'mockToolResponse':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationScenarioScenarioExpectationToolExpectationMockToolResponse,
            Map<String, dynamic>
          >(mockToolResponse, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expectedToolCall: pulumi.decodeOptionalObjectInput(
        map['expectedToolCall'],
        EvaluationScenarioScenarioExpectationToolExpectationExpectedToolCall
            .fromMap,
      ),
      mockToolResponse: pulumi.decodeOptionalObjectInput(
        map['mockToolResponse'],
        EvaluationScenarioScenarioExpectationToolExpectationMockToolResponse
            .fromMap,
      ),
    );
  }
}

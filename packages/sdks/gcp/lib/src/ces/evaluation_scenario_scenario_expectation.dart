// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'evaluation_scenario_scenario_expectation_agent_response.dart';
import 'evaluation_scenario_scenario_expectation_tool_expectation.dart';

class const EvaluationScenarioScenarioExpectation({
  /// Agent response.
  /// Structure is documented below.
  final pulumi.Input<EvaluationScenarioScenarioExpectationAgentResponse?>?
  agentResponse,

  /// Tool expectation.
  /// Structure is documented below.
  final pulumi.Input<EvaluationScenarioScenarioExpectationToolExpectation?>?
  toolExpectation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentResponse':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationScenarioScenarioExpectationAgentResponse,
            Map<String, dynamic>
          >(agentResponse, (value) => value.toMap()),
      'toolExpectation':
          ?pulumi.Input.mapOptionalInputValue<
            EvaluationScenarioScenarioExpectationToolExpectation,
            Map<String, dynamic>
          >(toolExpectation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentResponse: pulumi.decodeOptionalObjectInput(
        map['agentResponse'],
        EvaluationScenarioScenarioExpectationAgentResponse.fromMap,
      ),
      toolExpectation: pulumi.decodeOptionalObjectInput(
        map['toolExpectation'],
        EvaluationScenarioScenarioExpectationToolExpectation.fromMap,
      ),
    );
  }
}

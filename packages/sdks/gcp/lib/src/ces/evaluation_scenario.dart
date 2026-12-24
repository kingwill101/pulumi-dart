// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'evaluation_scenario_scenario_expectation.dart';
import 'evaluation_scenario_user_fact.dart';

class const EvaluationScenario({
  /// Evaluation expectations.
  final pulumi.Input<List<String>?>? evaluationExpectations,

  /// Max turns.
  final pulumi.Input<int?>? maxTurns,

  /// Rubrics.
  required final pulumi.Input<List<String>> rubrics,

  /// Scenario expectations.
  /// Structure is documented below.
  required final pulumi.Input<List<EvaluationScenarioScenarioExpectation>>
  scenarioExpectations,

  /// The task to evaluate.
  required final pulumi.Input<String> task,

  /// Task completion behavior.
  final pulumi.Input<String?>? taskCompletionBehavior,

  /// Facts about the user as a key value pair.
  /// Structure is documented below.
  final pulumi.Input<List<EvaluationScenarioUserFact>?>? userFacts,

  /// User goal behavior.
  final pulumi.Input<String?>? userGoalBehavior,

  /// Variables / Session Parameters as context for the session, keyed by variable names. Members of this struct will override any default values set by the system.
  final pulumi.Input<Map<String, String>?>? variableOverrides,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'evaluationExpectations': ?evaluationExpectations,
      'maxTurns': ?maxTurns,
      'rubrics': rubrics,
      'scenarioExpectations':
          pulumi.Input.mapInputValue<
            List<EvaluationScenarioScenarioExpectation>,
            List<Map<String, dynamic>>
          >(
            scenarioExpectations,
            (value) =>
                pulumi.Input.encodeList<
                  EvaluationScenarioScenarioExpectation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'task': task,
      'taskCompletionBehavior': ?taskCompletionBehavior,
      'userFacts':
          ?pulumi.Input.mapOptionalInputValue<
            List<EvaluationScenarioUserFact>,
            List<Map<String, dynamic>>
          >(
            userFacts,
            (value) =>
                pulumi.Input.encodeList<
                  EvaluationScenarioUserFact,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'userGoalBehavior': ?userGoalBehavior,
      'variableOverrides': ?variableOverrides,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      evaluationExpectations: pulumi.decodeOptionalInput(
        map['evaluationExpectations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maxTurns: pulumi.decodeOptionalInput(map['maxTurns'], pulumi.decodeInt),
      rubrics: pulumi.decodeInput(
        map['rubrics'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scenarioExpectations: pulumi.decodeInput(
        map['scenarioExpectations'],
        (value) => pulumi.decodeObjectList(
          value,
          EvaluationScenarioScenarioExpectation.fromMap,
        ),
      ),
      task: pulumi.decodeInput(map['task'], pulumi.decodeString),
      taskCompletionBehavior: pulumi.decodeOptionalInput(
        map['taskCompletionBehavior'],
        pulumi.decodeString,
      ),
      userFacts: pulumi.decodeOptionalInput(
        map['userFacts'],
        (value) =>
            pulumi.decodeObjectList(value, EvaluationScenarioUserFact.fromMap),
      ),
      userGoalBehavior: pulumi.decodeOptionalInput(
        map['userGoalBehavior'],
        pulumi.decodeString,
      ),
      variableOverrides: pulumi.decodeOptionalInput(
        map['variableOverrides'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

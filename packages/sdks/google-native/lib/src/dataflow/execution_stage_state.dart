// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'execution_stage_state_execution_stage_state.dart';

/// A message describing the state of a particular execution stage.
class const ExecutionStageState({
  /// The time at which the stage transitioned to this state.
  final pulumi.Input<String?>? currentStateTime,

  /// The name of the execution stage.
  final pulumi.Input<String?>? executionStageName,

  /// Executions stage states allow the same set of values as JobState.
  final pulumi.Input<ExecutionStageStateExecutionStageState?>?
  executionStageState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentStateTime': ?currentStateTime,
      'executionStageName': ?executionStageName,
      'executionStageState':
          ?pulumi.Input.mapOptionalInputValue<
            ExecutionStageStateExecutionStageState,
            String
          >(executionStageState, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentStateTime: pulumi.decodeOptionalInput(
        map['currentStateTime'],
        pulumi.decodeString,
      ),
      executionStageName: pulumi.decodeOptionalInput(
        map['executionStageName'],
        pulumi.decodeString,
      ),
      executionStageState: pulumi.decodeEnumOptionalInput(
        map['executionStageState'],
        ExecutionStageStateExecutionStageState.fromValue,
      ),
    );
  }
}

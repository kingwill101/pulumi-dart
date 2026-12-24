// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A message describing the state of a particular execution stage.
class const ExecutionStageStateResponse({
  /// The time at which the stage transitioned to this state.
  required final pulumi.Input<String> currentStateTime,

  /// The name of the execution stage.
  required final pulumi.Input<String> executionStageName,

  /// Executions stage states allow the same set of values as JobState.
  required final pulumi.Input<String> executionStageState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentStateTime': currentStateTime,
      'executionStageName': executionStageName,
      'executionStageState': executionStageState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentStateTime: pulumi.decodeInput(
        map['currentStateTime'],
        pulumi.decodeString,
      ),
      executionStageName: pulumi.decodeInput(
        map['executionStageName'],
        pulumi.decodeString,
      ),
      executionStageState: pulumi.decodeInput(
        map['executionStageState'],
        pulumi.decodeString,
      ),
    );
  }
}

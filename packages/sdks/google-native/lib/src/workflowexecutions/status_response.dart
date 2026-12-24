// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'step_response.dart';

/// Represents the current status of this execution.
class const StatusResponse({
  /// A list of currently executing or last executed step names for the workflow execution currently running. If the workflow has succeeded or failed, this is the last attempted or executed step. Presently, if the current step is inside a subworkflow, the list only includes that step. In the future, the list will contain items for each step in the call stack, starting with the outermost step in the `main` subworkflow, and ending with the most deeply nested step.
  required final pulumi.Input<List<StepResponse>> currentSteps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentSteps':
          pulumi.Input.mapInputValue<
            List<StepResponse>,
            List<Map<String, dynamic>>
          >(
            currentSteps,
            (value) =>
                pulumi.Input.encodeList<StepResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentSteps: pulumi.decodeInput(
        map['currentSteps'],
        (value) => pulumi.decodeObjectList(value, StepResponse.fromMap),
      ),
    );
  }
}

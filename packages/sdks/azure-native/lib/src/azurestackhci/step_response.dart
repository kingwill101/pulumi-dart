// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Progress representation of the update run steps.
class const StepResponse({
  /// More detailed description of the step.
  final pulumi.Input<String?>? description,

  /// When the step reached a terminal state.
  final pulumi.Input<String?>? endTimeUtc,

  /// Error message, specified if the step is in a failed state.
  final pulumi.Input<String?>? errorMessage,

  /// Expected execution time of a given step. This is optionally authored in the update action plan and can be empty.
  final pulumi.Input<String?>? expectedExecutionTime,

  /// Completion time of this step or the last completed sub-step.
  final pulumi.Input<String?>? lastUpdatedTimeUtc,

  /// Name of the step.
  final pulumi.Input<String?>? name,

  /// When the step started, or empty if it has not started executing.
  final pulumi.Input<String?>? startTimeUtc,

  /// Status of the step, bubbled up from the ECE action plan for installation attempts. Values are: 'Success', 'Error', 'InProgress', and 'Unknown status'.
  final pulumi.Input<String?>? status,

  /// Recursive model for child steps of this step.
  final pulumi.Input<List<StepResponse>?>? steps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'endTimeUtc': ?endTimeUtc,
      'errorMessage': ?errorMessage,
      'expectedExecutionTime': ?expectedExecutionTime,
      'lastUpdatedTimeUtc': ?lastUpdatedTimeUtc,
      'name': ?name,
      'startTimeUtc': ?startTimeUtc,
      'status': ?status,
      'steps':
          ?pulumi.Input.mapOptionalInputValue<
            List<StepResponse>,
            List<Map<String, dynamic>>
          >(
            steps,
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
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      endTimeUtc: pulumi.decodeOptionalInput(
        map['endTimeUtc'],
        pulumi.decodeString,
      ),
      errorMessage: pulumi.decodeOptionalInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      expectedExecutionTime: pulumi.decodeOptionalInput(
        map['expectedExecutionTime'],
        pulumi.decodeString,
      ),
      lastUpdatedTimeUtc: pulumi.decodeOptionalInput(
        map['lastUpdatedTimeUtc'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      startTimeUtc: pulumi.decodeOptionalInput(
        map['startTimeUtc'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      steps: pulumi.decodeOptionalInput(
        map['steps'],
        (value) => pulumi.decodeObjectList(value, StepResponse.fromMap),
      ),
    );
  }
}

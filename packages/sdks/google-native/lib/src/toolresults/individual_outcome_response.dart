// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'duration_response.dart';

/// Step Id and outcome of each individual step that was run as a group with other steps with the same configuration.
class const IndividualOutcomeResponse({
  /// Unique int given to each step. Ranges from 0(inclusive) to total number of steps(exclusive). The primary step is 0.
  required final pulumi.Input<int> multistepNumber,
  required final pulumi.Input<String> outcomeSummary,

  /// How long it took for this step to run.
  required final pulumi.Input<DurationResponse> runDuration,
  required final pulumi.Input<String> stepId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'multistepNumber': multistepNumber,
      'outcomeSummary': outcomeSummary,
      'runDuration':
          pulumi.Input.mapInputValue<DurationResponse, Map<String, dynamic>>(
            runDuration,
            (value) => value.toMap(),
          ),
      'stepId': stepId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      multistepNumber: pulumi.decodeInput(
        map['multistepNumber'],
        pulumi.decodeInt,
      ),
      outcomeSummary: pulumi.decodeInput(
        map['outcomeSummary'],
        pulumi.decodeString,
      ),
      runDuration: pulumi.decodeObjectInput(
        map['runDuration'],
        DurationResponse.fromMap,
      ),
      stepId: pulumi.decodeInput(map['stepId'], pulumi.decodeString),
    );
  }
}

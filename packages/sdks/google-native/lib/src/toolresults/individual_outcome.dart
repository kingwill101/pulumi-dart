// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'duration.dart';
import 'individual_outcome_outcome_summary.dart';

/// Step Id and outcome of each individual step that was run as a group with other steps with the same configuration.
class const IndividualOutcome({
  /// Unique int given to each step. Ranges from 0(inclusive) to total number of steps(exclusive). The primary step is 0.
  final pulumi.Input<int?>? multistepNumber,
  final pulumi.Input<IndividualOutcomeOutcomeSummary?>? outcomeSummary,

  /// How long it took for this step to run.
  final pulumi.Input<Duration?>? runDuration,
  final pulumi.Input<String?>? stepId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'multistepNumber': ?multistepNumber,
      'outcomeSummary':
          ?pulumi.Input.mapOptionalInputValue<
            IndividualOutcomeOutcomeSummary,
            String
          >(outcomeSummary, (value) => value.wireValue),
      'runDuration':
          ?pulumi.Input.mapOptionalInputValue<Duration, Map<String, dynamic>>(
            runDuration,
            (value) => value.toMap(),
          ),
      'stepId': ?stepId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      multistepNumber: pulumi.decodeOptionalInput(
        map['multistepNumber'],
        pulumi.decodeInt,
      ),
      outcomeSummary: pulumi.decodeEnumOptionalInput(
        map['outcomeSummary'],
        IndividualOutcomeOutcomeSummary.fromValue,
      ),
      runDuration: pulumi.decodeOptionalObjectInput(
        map['runDuration'],
        Duration.fromMap,
      ),
      stepId: pulumi.decodeOptionalInput(map['stepId'], pulumi.decodeString),
    );
  }
}

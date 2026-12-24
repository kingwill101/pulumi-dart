// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bqml_iteration_result.dart';
import 'bqml_training_run_training_options.dart';

class const BqmlTrainingRun({
  /// [Output-only, Beta] List of each iteration results.
  final pulumi.Input<List<BqmlIterationResult>?>? iterationResults,

  /// [Output-only, Beta] Training run start time in milliseconds since the epoch.
  final pulumi.Input<String?>? startTime,

  /// [Output-only, Beta] Different state applicable for a training run. IN PROGRESS: Training run is in progress. FAILED: Training run ended due to a non-retryable failure. SUCCEEDED: Training run successfully completed. CANCELLED: Training run cancelled by the user.
  final pulumi.Input<String?>? state,

  /// [Output-only, Beta] Training options used by this training run. These options are mutable for subsequent training runs. Default values are explicitly stored for options not specified in the input query of the first training run. For subsequent training runs, any option not explicitly specified in the input query will be copied from the previous training run.
  final pulumi.Input<BqmlTrainingRunTrainingOptions?>? trainingOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iterationResults':
          ?pulumi.Input.mapOptionalInputValue<
            List<BqmlIterationResult>,
            List<Map<String, dynamic>>
          >(
            iterationResults,
            (value) =>
                pulumi.Input.encodeList<
                  BqmlIterationResult,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'startTime': ?startTime,
      'state': ?state,
      'trainingOptions':
          ?pulumi.Input.mapOptionalInputValue<
            BqmlTrainingRunTrainingOptions,
            Map<String, dynamic>
          >(trainingOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iterationResults: pulumi.decodeOptionalInput(
        map['iterationResults'],
        (value) => pulumi.decodeObjectList(value, BqmlIterationResult.fromMap),
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      trainingOptions: pulumi.decodeOptionalObjectInput(
        map['trainingOptions'],
        BqmlTrainingRunTrainingOptions.fromMap,
      ),
    );
  }
}

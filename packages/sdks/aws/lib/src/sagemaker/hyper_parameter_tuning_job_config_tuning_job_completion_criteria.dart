// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hyper_parameter_tuning_job_config_tuning_job_completion_criteria_best_objective_not_improving.dart';
import 'hyper_parameter_tuning_job_config_tuning_job_completion_criteria_convergence_detected.dart';

class const HyperParameterTuningJobConfigTuningJobCompletionCriteria({
  /// Stop condition for non-improving jobs. See `bestObjectiveNotImproving`.
  final pulumi.Input<
    HyperParameterTuningJobConfigTuningJobCompletionCriteriaBestObjectiveNotImproving?
  >?
  bestObjectiveNotImproving,

  /// Stop condition based on convergence. See `convergenceDetected`.
  final pulumi.Input<
    HyperParameterTuningJobConfigTuningJobCompletionCriteriaConvergenceDetected?
  >?
  convergenceDetected,

  /// Target metric value that can stop tuning.
  final pulumi.Input<double?>? targetObjectiveMetricValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bestObjectiveNotImproving':
          ?pulumi.Input.mapOptionalInputValue<
            HyperParameterTuningJobConfigTuningJobCompletionCriteriaBestObjectiveNotImproving,
            Map<String, dynamic>
          >(bestObjectiveNotImproving, (value) => value.toMap()),
      'convergenceDetected':
          ?pulumi.Input.mapOptionalInputValue<
            HyperParameterTuningJobConfigTuningJobCompletionCriteriaConvergenceDetected,
            Map<String, dynamic>
          >(convergenceDetected, (value) => value.toMap()),
      'targetObjectiveMetricValue': ?targetObjectiveMetricValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bestObjectiveNotImproving: pulumi.decodeOptionalObjectInput(
        map['bestObjectiveNotImproving'],
        HyperParameterTuningJobConfigTuningJobCompletionCriteriaBestObjectiveNotImproving
            .fromMap,
      ),
      convergenceDetected: pulumi.decodeOptionalObjectInput(
        map['convergenceDetected'],
        HyperParameterTuningJobConfigTuningJobCompletionCriteriaConvergenceDetected
            .fromMap,
      ),
      targetObjectiveMetricValue: pulumi.decodeOptionalInput(
        map['targetObjectiveMetricValue'],
        pulumi.decodeNumber,
      ),
    );
  }
}

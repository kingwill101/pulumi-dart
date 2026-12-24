// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hyper_parameter_tuning_job_config_objective.dart';
import 'hyper_parameter_tuning_job_config_parameter_ranges.dart';
import 'hyper_parameter_tuning_job_config_resource_limits.dart';
import 'hyper_parameter_tuning_job_config_strategy_config.dart';
import 'hyper_parameter_tuning_job_config_tuning_job_completion_criteria.dart';

class const HyperParameterTuningJobConfig({
  /// Objective metric used by tuning. See `objective`.
  final pulumi.Input<HyperParameterTuningJobConfigObjective?>? objective,

  /// Hyperparameter search ranges. See `parameterRanges`.
  final pulumi.Input<HyperParameterTuningJobConfigParameterRanges?>?
  parameterRanges,

  /// Random seed for tuning.
  final pulumi.Input<int?>? randomSeed,

  /// Training job limits for tuning. See `resourceLimits`.
  required final pulumi.Input<HyperParameterTuningJobConfigResourceLimits>
  resourceLimits,

  /// Search strategy for tuning.
  required final pulumi.Input<String> strategy,

  /// Extra strategy options. See `strategyConfig`.
  final pulumi.Input<HyperParameterTuningJobConfigStrategyConfig?>?
  strategyConfig,

  /// Early stopping behavior for training jobs.
  final pulumi.Input<String?>? trainingJobEarlyStoppingType,

  /// Conditions to complete tuning. See `tuningJobCompletionCriteria`.
  final pulumi.Input<HyperParameterTuningJobConfigTuningJobCompletionCriteria?>?
  tuningJobCompletionCriteria,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'objective':
          ?pulumi.Input.mapOptionalInputValue<
            HyperParameterTuningJobConfigObjective,
            Map<String, dynamic>
          >(objective, (value) => value.toMap()),
      'parameterRanges':
          ?pulumi.Input.mapOptionalInputValue<
            HyperParameterTuningJobConfigParameterRanges,
            Map<String, dynamic>
          >(parameterRanges, (value) => value.toMap()),
      'randomSeed': ?randomSeed,
      'resourceLimits':
          pulumi.Input.mapInputValue<
            HyperParameterTuningJobConfigResourceLimits,
            Map<String, dynamic>
          >(resourceLimits, (value) => value.toMap()),
      'strategy': strategy,
      'strategyConfig':
          ?pulumi.Input.mapOptionalInputValue<
            HyperParameterTuningJobConfigStrategyConfig,
            Map<String, dynamic>
          >(strategyConfig, (value) => value.toMap()),
      'trainingJobEarlyStoppingType': ?trainingJobEarlyStoppingType,
      'tuningJobCompletionCriteria':
          ?pulumi.Input.mapOptionalInputValue<
            HyperParameterTuningJobConfigTuningJobCompletionCriteria,
            Map<String, dynamic>
          >(tuningJobCompletionCriteria, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      objective: pulumi.decodeOptionalObjectInput(
        map['objective'],
        HyperParameterTuningJobConfigObjective.fromMap,
      ),
      parameterRanges: pulumi.decodeOptionalObjectInput(
        map['parameterRanges'],
        HyperParameterTuningJobConfigParameterRanges.fromMap,
      ),
      randomSeed: pulumi.decodeOptionalInput(
        map['randomSeed'],
        pulumi.decodeInt,
      ),
      resourceLimits: pulumi.decodeObjectInput(
        map['resourceLimits'],
        HyperParameterTuningJobConfigResourceLimits.fromMap,
      ),
      strategy: pulumi.decodeInput(map['strategy'], pulumi.decodeString),
      strategyConfig: pulumi.decodeOptionalObjectInput(
        map['strategyConfig'],
        HyperParameterTuningJobConfigStrategyConfig.fromMap,
      ),
      trainingJobEarlyStoppingType: pulumi.decodeOptionalInput(
        map['trainingJobEarlyStoppingType'],
        pulumi.decodeString,
      ),
      tuningJobCompletionCriteria: pulumi.decodeOptionalObjectInput(
        map['tuningJobCompletionCriteria'],
        HyperParameterTuningJobConfigTuningJobCompletionCriteria.fromMap,
      ),
    );
  }
}

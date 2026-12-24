// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hyper_parameter_tuning_job_autotune.dart';
import 'hyper_parameter_tuning_job_config.dart';
import 'hyper_parameter_tuning_job_timeouts.dart';
import 'hyper_parameter_tuning_job_training_job_definition.dart';
import 'hyper_parameter_tuning_job_warm_start_config.dart';

/// {@template pulumi_sagemaker_hyper_parameter_tuning_job_hyper_parameter_tuning_job_args_doc}
/// The set of arguments for HyperParameterTuningJob.
/// {@endtemplate}
/// {@macro pulumi_sagemaker_hyper_parameter_tuning_job_hyper_parameter_tuning_job_args_doc}
class const HyperParameterTuningJobArgs({
  /// Autotune settings. See `autotune`.
  final pulumi.Input<HyperParameterTuningJobAutotune?>? autotune,

  /// Tuning job settings. See `config`.
  required final pulumi.Input<HyperParameterTuningJobConfig> config,

  /// Name of the tuning job.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to this resource.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<HyperParameterTuningJobTimeouts?>? timeouts,

  /// Single training job definition for tuning. See `trainingJobDefinition`.
  final pulumi.Input<HyperParameterTuningJobTrainingJobDefinition?>?
  trainingJobDefinition,

  /// Multiple training job definitions for tuning. See `trainingJobDefinition`.
  final pulumi.Input<List<HyperParameterTuningJobTrainingJobDefinition>?>?
  trainingJobDefinitions,

  /// Warm start settings. See `warmStartConfig`.
  final pulumi.Input<HyperParameterTuningJobWarmStartConfig?>? warmStartConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autotune':
          ?pulumi.Input.mapOptionalInputValue<
            HyperParameterTuningJobAutotune,
            Map<String, dynamic>
          >(autotune, (value) => value.toMap()),
      'config':
          pulumi.Input.mapInputValue<
            HyperParameterTuningJobConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            HyperParameterTuningJobTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'trainingJobDefinition':
          ?pulumi.Input.mapOptionalInputValue<
            HyperParameterTuningJobTrainingJobDefinition,
            Map<String, dynamic>
          >(trainingJobDefinition, (value) => value.toMap()),
      'trainingJobDefinitions':
          ?pulumi.Input.mapOptionalInputValue<
            List<HyperParameterTuningJobTrainingJobDefinition>,
            List<Map<String, dynamic>>
          >(
            trainingJobDefinitions,
            (value) =>
                pulumi.Input.encodeList<
                  HyperParameterTuningJobTrainingJobDefinition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'warmStartConfig':
          ?pulumi.Input.mapOptionalInputValue<
            HyperParameterTuningJobWarmStartConfig,
            Map<String, dynamic>
          >(warmStartConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autotune: pulumi.decodeOptionalObjectInput(
        map['autotune'],
        HyperParameterTuningJobAutotune.fromMap,
      ),
      config: pulumi.decodeObjectInput(
        map['config'],
        HyperParameterTuningJobConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        HyperParameterTuningJobTimeouts.fromMap,
      ),
      trainingJobDefinition: pulumi.decodeOptionalObjectInput(
        map['trainingJobDefinition'],
        HyperParameterTuningJobTrainingJobDefinition.fromMap,
      ),
      trainingJobDefinitions: pulumi.decodeOptionalInput(
        map['trainingJobDefinitions'],
        (value) => pulumi.decodeObjectList(
          value,
          HyperParameterTuningJobTrainingJobDefinition.fromMap,
        ),
      ),
      warmStartConfig: pulumi.decodeOptionalObjectInput(
        map['warmStartConfig'],
        HyperParameterTuningJobWarmStartConfig.fromMap,
      ),
    );
  }
}

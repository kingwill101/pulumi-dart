// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hyper_parameter_tuning_job_training_job_definition_input_data_config_data_source_s3_data_source_hub_access_config.dart';
import 'hyper_parameter_tuning_job_training_job_definition_input_data_config_data_source_s3_data_source_model_access_config.dart';

class const HyperParameterTuningJobTrainingJobDefinitionInputDataConfigDataSourceS3DataSource({
  /// Attribute names for Pipe mode.
  final pulumi.Input<List<String>?>? attributeNames,

  /// Hub access settings. See `hubAccessConfig`.
  final pulumi.Input<
    HyperParameterTuningJobTrainingJobDefinitionInputDataConfigDataSourceS3DataSourceHubAccessConfig?
  >?
  hubAccessConfig,

  /// Instance group names used with this channel.
  final pulumi.Input<List<String>?>? instanceGroupNames,

  /// Model access settings. See `modelAccessConfig`.
  final pulumi.Input<
    HyperParameterTuningJobTrainingJobDefinitionInputDataConfigDataSourceS3DataSourceModelAccessConfig?
  >?
  modelAccessConfig,

  /// Distribution mode for S3 data.
  final pulumi.Input<String?>? s3DataDistributionType,

  /// S3 data type.
  required final pulumi.Input<String> s3DataType,

  /// S3 or HTTPS source URI.
  required final pulumi.Input<String> s3Uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributeNames': ?attributeNames,
      'hubAccessConfig':
          ?pulumi.Input.mapOptionalInputValue<
            HyperParameterTuningJobTrainingJobDefinitionInputDataConfigDataSourceS3DataSourceHubAccessConfig,
            Map<String, dynamic>
          >(hubAccessConfig, (value) => value.toMap()),
      'instanceGroupNames': ?instanceGroupNames,
      'modelAccessConfig':
          ?pulumi.Input.mapOptionalInputValue<
            HyperParameterTuningJobTrainingJobDefinitionInputDataConfigDataSourceS3DataSourceModelAccessConfig,
            Map<String, dynamic>
          >(modelAccessConfig, (value) => value.toMap()),
      's3DataDistributionType': ?s3DataDistributionType,
      's3DataType': s3DataType,
      's3Uri': s3Uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributeNames: pulumi.decodeOptionalInput(
        map['attributeNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hubAccessConfig: pulumi.decodeOptionalObjectInput(
        map['hubAccessConfig'],
        HyperParameterTuningJobTrainingJobDefinitionInputDataConfigDataSourceS3DataSourceHubAccessConfig
            .fromMap,
      ),
      instanceGroupNames: pulumi.decodeOptionalInput(
        map['instanceGroupNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      modelAccessConfig: pulumi.decodeOptionalObjectInput(
        map['modelAccessConfig'],
        HyperParameterTuningJobTrainingJobDefinitionInputDataConfigDataSourceS3DataSourceModelAccessConfig
            .fromMap,
      ),
      s3DataDistributionType: pulumi.decodeOptionalInput(
        map['s3DataDistributionType'],
        pulumi.decodeString,
      ),
      s3DataType: pulumi.decodeInput(map['s3DataType'], pulumi.decodeString),
      s3Uri: pulumi.decodeInput(map['s3Uri'], pulumi.decodeString),
    );
  }
}

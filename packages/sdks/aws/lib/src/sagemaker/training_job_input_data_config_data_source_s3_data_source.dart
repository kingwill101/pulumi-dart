// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'training_job_input_data_config_data_source_s3_data_source_hub_access_config.dart';
import 'training_job_input_data_config_data_source_s3_data_source_model_access_config.dart';

class const TrainingJobInputDataConfigDataSourceS3DataSource({
  /// List of attribute names to include in the training dataset. Maximum of 16.
  final pulumi.Input<List<String>?>? attributeNames,

  /// SageMaker AI Hub access configuration. See `hubAccessConfig` below.
  final pulumi.Input<
    TrainingJobInputDataConfigDataSourceS3DataSourceHubAccessConfig?
  >?
  hubAccessConfig,

  /// List of instance group names for the training data distribution. Maximum of 5.
  final pulumi.Input<List<String>?>? instanceGroupNames,

  /// Model access configuration. See `modelAccessConfig` below.
  final pulumi.Input<
    TrainingJobInputDataConfigDataSourceS3DataSourceModelAccessConfig?
  >?
  modelAccessConfig,

  /// Distribution type for S3 data. Valid values: `FullyReplicated`, `ShardedByS3Key`.
  final pulumi.Input<String?>? s3DataDistributionType,

  /// S3 data type. Valid values: `ManifestFile`, `S3Prefix`, `AugmentedManifestFile`.
  required final pulumi.Input<String> s3DataType,

  /// S3 URI of the data.
  required final pulumi.Input<String> s3Uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributeNames': ?attributeNames,
      'hubAccessConfig':
          ?pulumi.Input.mapOptionalInputValue<
            TrainingJobInputDataConfigDataSourceS3DataSourceHubAccessConfig,
            Map<String, dynamic>
          >(hubAccessConfig, (value) => value.toMap()),
      'instanceGroupNames': ?instanceGroupNames,
      'modelAccessConfig':
          ?pulumi.Input.mapOptionalInputValue<
            TrainingJobInputDataConfigDataSourceS3DataSourceModelAccessConfig,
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
        TrainingJobInputDataConfigDataSourceS3DataSourceHubAccessConfig.fromMap,
      ),
      instanceGroupNames: pulumi.decodeOptionalInput(
        map['instanceGroupNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      modelAccessConfig: pulumi.decodeOptionalObjectInput(
        map['modelAccessConfig'],
        TrainingJobInputDataConfigDataSourceS3DataSourceModelAccessConfig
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

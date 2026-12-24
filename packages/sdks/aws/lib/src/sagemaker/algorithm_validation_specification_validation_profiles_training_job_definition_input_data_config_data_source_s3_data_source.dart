// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'algorithm_validation_specification_validation_profiles_training_job_definition_input_data_config_data_source_s3_data_source_hub_access_config.dart';
import 'algorithm_validation_specification_validation_profiles_training_job_definition_input_data_config_data_source_s3_data_source_model_access_config.dart';

class const AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionInputDataConfigDataSourceS3DataSource({
  /// List of JSON attribute names to select from the input data.
  final pulumi.Input<List<String>?>? attributeNames,
  final pulumi.Input<
    AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionInputDataConfigDataSourceS3DataSourceHubAccessConfig?
  >?
  hubAccessConfig,

  /// Instance group names associated with the data source.
  final pulumi.Input<List<String>?>? instanceGroupNames,
  final pulumi.Input<
    AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionInputDataConfigDataSourceS3DataSourceModelAccessConfig?
  >?
  modelAccessConfig,

  /// Distribution type for S3 data. Allowed values are: `FullyReplicated` and `ShardedByS3Key`.
  final pulumi.Input<String?>? s3DataDistributionType,
  required final pulumi.Input<String> s3DataType,
  required final pulumi.Input<String> s3Uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributeNames': ?attributeNames,
      'hubAccessConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionInputDataConfigDataSourceS3DataSourceHubAccessConfig,
            Map<String, dynamic>
          >(hubAccessConfig, (value) => value.toMap()),
      'instanceGroupNames': ?instanceGroupNames,
      'modelAccessConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionInputDataConfigDataSourceS3DataSourceModelAccessConfig,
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
        AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionInputDataConfigDataSourceS3DataSourceHubAccessConfig
            .fromMap,
      ),
      instanceGroupNames: pulumi.decodeOptionalInput(
        map['instanceGroupNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      modelAccessConfig: pulumi.decodeOptionalObjectInput(
        map['modelAccessConfig'],
        AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionInputDataConfigDataSourceS3DataSourceModelAccessConfig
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

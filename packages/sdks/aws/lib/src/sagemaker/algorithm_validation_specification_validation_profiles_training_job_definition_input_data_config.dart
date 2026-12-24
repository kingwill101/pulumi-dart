// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'algorithm_validation_specification_validation_profiles_training_job_definition_input_data_config_data_source.dart';
import 'algorithm_validation_specification_validation_profiles_training_job_definition_input_data_config_shuffle_config.dart';

class const AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionInputDataConfig({
  /// Name of the channel.
  required final pulumi.Input<String> channelName,

  /// Compression type of the input data. Allowed values are: `None` and `Gzip`.
  final pulumi.Input<String?>? compressionType,

  /// MIME type of the input data.
  final pulumi.Input<String?>? contentType,

  /// Source of the input data. See Data Source.
  required final pulumi.Input<
    AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionInputDataConfigDataSource
  >
  dataSource,

  /// Training input mode for the channel. Allowed values are: `Pipe`, `File`, and `FastFile`.
  final pulumi.Input<String?>? inputMode,

  /// Record wrapper type. Allowed values are: `None` and `RecordIO`.
  final pulumi.Input<String?>? recordWrapperType,

  /// Shuffle configuration for the channel. See Shuffle Config.
  final pulumi.Input<
    AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionInputDataConfigShuffleConfig?
  >?
  shuffleConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channelName': channelName,
      'compressionType': ?compressionType,
      'contentType': ?contentType,
      'dataSource':
          pulumi.Input.mapInputValue<
            AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionInputDataConfigDataSource,
            Map<String, dynamic>
          >(dataSource, (value) => value.toMap()),
      'inputMode': ?inputMode,
      'recordWrapperType': ?recordWrapperType,
      'shuffleConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionInputDataConfigShuffleConfig,
            Map<String, dynamic>
          >(shuffleConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channelName: pulumi.decodeInput(map['channelName'], pulumi.decodeString),
      compressionType: pulumi.decodeOptionalInput(
        map['compressionType'],
        pulumi.decodeString,
      ),
      contentType: pulumi.decodeOptionalInput(
        map['contentType'],
        pulumi.decodeString,
      ),
      dataSource: pulumi.decodeObjectInput(
        map['dataSource'],
        AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionInputDataConfigDataSource
            .fromMap,
      ),
      inputMode: pulumi.decodeOptionalInput(
        map['inputMode'],
        pulumi.decodeString,
      ),
      recordWrapperType: pulumi.decodeOptionalInput(
        map['recordWrapperType'],
        pulumi.decodeString,
      ),
      shuffleConfig: pulumi.decodeOptionalObjectInput(
        map['shuffleConfig'],
        AlgorithmValidationSpecificationValidationProfilesTrainingJobDefinitionInputDataConfigShuffleConfig
            .fromMap,
      ),
    );
  }
}

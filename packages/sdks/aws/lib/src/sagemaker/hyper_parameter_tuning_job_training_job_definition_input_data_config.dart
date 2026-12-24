// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hyper_parameter_tuning_job_training_job_definition_input_data_config_data_source.dart';
import 'hyper_parameter_tuning_job_training_job_definition_input_data_config_shuffle_config.dart';

class const HyperParameterTuningJobTrainingJobDefinitionInputDataConfig({
  /// Input channel name.
  required final pulumi.Input<String> channelName,

  /// Compression type.
  final pulumi.Input<String?>? compressionType,

  /// Content type string.
  final pulumi.Input<String?>? contentType,

  /// Data source settings. See `dataSource`.
  required final pulumi.Input<
    HyperParameterTuningJobTrainingJobDefinitionInputDataConfigDataSource
  >
  dataSource,

  /// Input mode.
  final pulumi.Input<String?>? inputMode,

  /// Record wrapper format.
  final pulumi.Input<String?>? recordWrapperType,

  /// Shuffling settings. See `shuffleConfig`.
  final pulumi.Input<
    HyperParameterTuningJobTrainingJobDefinitionInputDataConfigShuffleConfig?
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
            HyperParameterTuningJobTrainingJobDefinitionInputDataConfigDataSource,
            Map<String, dynamic>
          >(dataSource, (value) => value.toMap()),
      'inputMode': ?inputMode,
      'recordWrapperType': ?recordWrapperType,
      'shuffleConfig':
          ?pulumi.Input.mapOptionalInputValue<
            HyperParameterTuningJobTrainingJobDefinitionInputDataConfigShuffleConfig,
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
        HyperParameterTuningJobTrainingJobDefinitionInputDataConfigDataSource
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
        HyperParameterTuningJobTrainingJobDefinitionInputDataConfigShuffleConfig
            .fromMap,
      ),
    );
  }
}

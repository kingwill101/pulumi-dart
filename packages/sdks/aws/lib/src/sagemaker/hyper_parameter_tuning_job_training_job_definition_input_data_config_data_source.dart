// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hyper_parameter_tuning_job_training_job_definition_input_data_config_data_source_file_system_data_source.dart';
import 'hyper_parameter_tuning_job_training_job_definition_input_data_config_data_source_s3_data_source.dart';

class const HyperParameterTuningJobTrainingJobDefinitionInputDataConfigDataSource({
  /// File system source settings. See `fileSystemDataSource`.
  final pulumi.Input<
    HyperParameterTuningJobTrainingJobDefinitionInputDataConfigDataSourceFileSystemDataSource?
  >?
  fileSystemDataSource,

  /// S3 source settings. See `s3DataSource`.
  final pulumi.Input<
    HyperParameterTuningJobTrainingJobDefinitionInputDataConfigDataSourceS3DataSource?
  >?
  s3DataSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileSystemDataSource':
          ?pulumi.Input.mapOptionalInputValue<
            HyperParameterTuningJobTrainingJobDefinitionInputDataConfigDataSourceFileSystemDataSource,
            Map<String, dynamic>
          >(fileSystemDataSource, (value) => value.toMap()),
      's3DataSource':
          ?pulumi.Input.mapOptionalInputValue<
            HyperParameterTuningJobTrainingJobDefinitionInputDataConfigDataSourceS3DataSource,
            Map<String, dynamic>
          >(s3DataSource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileSystemDataSource: pulumi.decodeOptionalObjectInput(
        map['fileSystemDataSource'],
        HyperParameterTuningJobTrainingJobDefinitionInputDataConfigDataSourceFileSystemDataSource
            .fromMap,
      ),
      s3DataSource: pulumi.decodeOptionalObjectInput(
        map['s3DataSource'],
        HyperParameterTuningJobTrainingJobDefinitionInputDataConfigDataSourceS3DataSource
            .fromMap,
      ),
    );
  }
}

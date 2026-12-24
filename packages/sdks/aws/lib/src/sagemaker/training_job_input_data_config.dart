// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'training_job_input_data_config_data_source.dart';
import 'training_job_input_data_config_shuffle_config.dart';

class const TrainingJobInputDataConfig({
  /// Name of the channel. Must be between 1 and 64 characters.
  required final pulumi.Input<String> channelName,

  /// Compression type for the input data. Valid values: `None`, `Gzip`.
  final pulumi.Input<String?>? compressionType,

  /// MIME type of the input data.
  final pulumi.Input<String?>? contentType,

  /// Location of the channel data. See `dataSource` below.
  final pulumi.Input<TrainingJobInputDataConfigDataSource?>? dataSource,

  /// Input mode for the channel data. Valid values: `File`, `Pipe`, `FastFile`.
  final pulumi.Input<String?>? inputMode,

  /// Record wrapper type. Valid values: `None`, `RecordIO`.
  final pulumi.Input<String?>? recordWrapperType,

  /// Configuration for shuffling data in the channel. See `shuffleConfig` below.
  final pulumi.Input<TrainingJobInputDataConfigShuffleConfig?>? shuffleConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channelName': channelName,
      'compressionType': ?compressionType,
      'contentType': ?contentType,
      'dataSource':
          ?pulumi.Input.mapOptionalInputValue<
            TrainingJobInputDataConfigDataSource,
            Map<String, dynamic>
          >(dataSource, (value) => value.toMap()),
      'inputMode': ?inputMode,
      'recordWrapperType': ?recordWrapperType,
      'shuffleConfig':
          ?pulumi.Input.mapOptionalInputValue<
            TrainingJobInputDataConfigShuffleConfig,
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
      dataSource: pulumi.decodeOptionalObjectInput(
        map['dataSource'],
        TrainingJobInputDataConfigDataSource.fromMap,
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
        TrainingJobInputDataConfigShuffleConfig.fromMap,
      ),
    );
  }
}

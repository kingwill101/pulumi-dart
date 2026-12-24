// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipe_source_parameters_kinesis_stream_parameters_dead_letter_config.dart';

class const PipeSourceParametersKinesisStreamParameters({
  final pulumi.Input<int?>? batchSize,
  final pulumi.Input<
    PipeSourceParametersKinesisStreamParametersDeadLetterConfig?
  >?
  deadLetterConfig,
  final pulumi.Input<int?>? maximumBatchingWindowInSeconds,
  final pulumi.Input<int?>? maximumRecordAgeInSeconds,
  final pulumi.Input<int?>? maximumRetryAttempts,
  final pulumi.Input<String?>? onPartialBatchItemFailure,
  final pulumi.Input<int?>? parallelizationFactor,
  required final pulumi.Input<String> startingPosition,

  /// With StartingPosition set to AT_TIMESTAMP, the time from which to start reading, in Unix time seconds.
  final pulumi.Input<String?>? startingPositionTimestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'batchSize': ?batchSize,
      'deadLetterConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PipeSourceParametersKinesisStreamParametersDeadLetterConfig,
            Map<String, dynamic>
          >(deadLetterConfig, (value) => value.toMap()),
      'maximumBatchingWindowInSeconds': ?maximumBatchingWindowInSeconds,
      'maximumRecordAgeInSeconds': ?maximumRecordAgeInSeconds,
      'maximumRetryAttempts': ?maximumRetryAttempts,
      'onPartialBatchItemFailure': ?onPartialBatchItemFailure,
      'parallelizationFactor': ?parallelizationFactor,
      'startingPosition': startingPosition,
      'startingPositionTimestamp': ?startingPositionTimestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      batchSize: pulumi.decodeOptionalInput(map['batchSize'], pulumi.decodeInt),
      deadLetterConfig: pulumi.decodeOptionalObjectInput(
        map['deadLetterConfig'],
        PipeSourceParametersKinesisStreamParametersDeadLetterConfig.fromMap,
      ),
      maximumBatchingWindowInSeconds: pulumi.decodeOptionalInput(
        map['maximumBatchingWindowInSeconds'],
        pulumi.decodeInt,
      ),
      maximumRecordAgeInSeconds: pulumi.decodeOptionalInput(
        map['maximumRecordAgeInSeconds'],
        pulumi.decodeInt,
      ),
      maximumRetryAttempts: pulumi.decodeOptionalInput(
        map['maximumRetryAttempts'],
        pulumi.decodeInt,
      ),
      onPartialBatchItemFailure: pulumi.decodeOptionalInput(
        map['onPartialBatchItemFailure'],
        pulumi.decodeString,
      ),
      parallelizationFactor: pulumi.decodeOptionalInput(
        map['parallelizationFactor'],
        pulumi.decodeInt,
      ),
      startingPosition: pulumi.decodeInput(
        map['startingPosition'],
        pulumi.decodeString,
      ),
      startingPositionTimestamp: pulumi.decodeOptionalInput(
        map['startingPositionTimestamp'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipe_log_configuration_cloudwatch_logs_log_destination.dart';
import 'pipe_log_configuration_firehose_log_destination.dart';
import 'pipe_log_configuration_s3_log_destination.dart';

class const PipeLogConfiguration({
  /// Amazon CloudWatch Logs logging configuration settings for the pipe. See `cloudwatchLogsLogDestination` Block for details.
  final pulumi.Input<PipeLogConfigurationCloudwatchLogsLogDestination?>?
  cloudwatchLogsLogDestination,

  /// Amazon Kinesis Data Firehose logging configuration settings for the pipe. See `firehoseLogDestination` Block for details.
  final pulumi.Input<PipeLogConfigurationFirehoseLogDestination?>?
  firehoseLogDestination,

  /// String list that specifies whether the execution data (specifically, the `payload`, `awsRequest`, and `awsResponse` fields) is included in the log messages for this pipe. This applies to all log destinations for the pipe. Valid values `ALL`.
  final pulumi.Input<List<String>?>? includeExecutionDatas,

  /// Level of logging detail to include. Valid values `OFF`, `ERROR`, `INFO` and `TRACE`.
  required final pulumi.Input<String> level,

  /// Amazon S3 logging configuration settings for the pipe. See `s3LogDestination` Block for details.
  final pulumi.Input<PipeLogConfigurationS3LogDestination?>? s3LogDestination,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatchLogsLogDestination':
          ?pulumi.Input.mapOptionalInputValue<
            PipeLogConfigurationCloudwatchLogsLogDestination,
            Map<String, dynamic>
          >(cloudwatchLogsLogDestination, (value) => value.toMap()),
      'firehoseLogDestination':
          ?pulumi.Input.mapOptionalInputValue<
            PipeLogConfigurationFirehoseLogDestination,
            Map<String, dynamic>
          >(firehoseLogDestination, (value) => value.toMap()),
      'includeExecutionDatas': ?includeExecutionDatas,
      'level': level,
      's3LogDestination':
          ?pulumi.Input.mapOptionalInputValue<
            PipeLogConfigurationS3LogDestination,
            Map<String, dynamic>
          >(s3LogDestination, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatchLogsLogDestination: pulumi.decodeOptionalObjectInput(
        map['cloudwatchLogsLogDestination'],
        PipeLogConfigurationCloudwatchLogsLogDestination.fromMap,
      ),
      firehoseLogDestination: pulumi.decodeOptionalObjectInput(
        map['firehoseLogDestination'],
        PipeLogConfigurationFirehoseLogDestination.fromMap,
      ),
      includeExecutionDatas: pulumi.decodeOptionalInput(
        map['includeExecutionDatas'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      level: pulumi.decodeInput(map['level'], pulumi.decodeString),
      s3LogDestination: pulumi.decodeOptionalObjectInput(
        map['s3LogDestination'],
        PipeLogConfigurationS3LogDestination.fromMap,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_logging_info_broker_logs_cloudwatch_logs.dart';
import 'cluster_logging_info_broker_logs_firehose.dart';
import 'cluster_logging_info_broker_logs_s3.dart';

class const ClusterLoggingInfoBrokerLogs({
  /// Configuration block for CloudWatch Logs settings. See `cloudwatchLogs` Block below.
  final pulumi.Input<ClusterLoggingInfoBrokerLogsCloudwatchLogs?>?
  cloudwatchLogs,

  /// Configuration block for Kinesis Data Firehose settings. See `firehose` Block below.
  final pulumi.Input<ClusterLoggingInfoBrokerLogsFirehose?>? firehose,

  /// Configuration block for S3 settings. See `s3` Block below.
  final pulumi.Input<ClusterLoggingInfoBrokerLogsS3?>? s3,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatchLogs':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterLoggingInfoBrokerLogsCloudwatchLogs,
            Map<String, dynamic>
          >(cloudwatchLogs, (value) => value.toMap()),
      'firehose':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterLoggingInfoBrokerLogsFirehose,
            Map<String, dynamic>
          >(firehose, (value) => value.toMap()),
      's3':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterLoggingInfoBrokerLogsS3,
            Map<String, dynamic>
          >(s3, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatchLogs: pulumi.decodeOptionalObjectInput(
        map['cloudwatchLogs'],
        ClusterLoggingInfoBrokerLogsCloudwatchLogs.fromMap,
      ),
      firehose: pulumi.decodeOptionalObjectInput(
        map['firehose'],
        ClusterLoggingInfoBrokerLogsFirehose.fromMap,
      ),
      s3: pulumi.decodeOptionalObjectInput(
        map['s3'],
        ClusterLoggingInfoBrokerLogsS3.fromMap,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_logging_info_cloudwatch_logs.dart';
import 'channel_logging_info_firehose.dart';
import 'channel_logging_info_s3.dart';

class const ChannelLoggingInfo({
  /// CloudWatch Logs destination for channel logs. See `cloudwatchLogs` Block below.
  final pulumi.Input<ChannelLoggingInfoCloudwatchLogs?>? cloudwatchLogs,

  /// Kinesis Data Firehose delivery stream destination for channel logs. See `firehose` Block below.
  final pulumi.Input<ChannelLoggingInfoFirehose?>? firehose,

  /// Amazon S3 destination for channel logs. See `s3` Block below.
  final pulumi.Input<ChannelLoggingInfoS3?>? s3,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatchLogs':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelLoggingInfoCloudwatchLogs,
            Map<String, dynamic>
          >(cloudwatchLogs, (value) => value.toMap()),
      'firehose':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelLoggingInfoFirehose,
            Map<String, dynamic>
          >(firehose, (value) => value.toMap()),
      's3':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelLoggingInfoS3,
            Map<String, dynamic>
          >(s3, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatchLogs: pulumi.decodeOptionalObjectInput(
        map['cloudwatchLogs'],
        ChannelLoggingInfoCloudwatchLogs.fromMap,
      ),
      firehose: pulumi.decodeOptionalObjectInput(
        map['firehose'],
        ChannelLoggingInfoFirehose.fromMap,
      ),
      s3: pulumi.decodeOptionalObjectInput(
        map['s3'],
        ChannelLoggingInfoS3.fromMap,
      ),
    );
  }
}

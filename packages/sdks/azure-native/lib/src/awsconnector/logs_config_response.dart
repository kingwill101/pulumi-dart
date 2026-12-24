// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_watch_logs_config_response.dart';
import 's3_logs_config_response.dart';

/// Definition of LogsConfig
class const LogsConfigResponse({
  /// &lt;p&gt; Information about CloudWatch Logs for a build project. CloudWatch Logs are enabled by default. &lt;/p&gt;
  final pulumi.Input<CloudWatchLogsConfigResponse?>? cloudWatchLogs,

  /// &lt;p&gt; Information about logs built to an S3 bucket for a build project. S3 logs are not enabled by default. &lt;/p&gt;
  final pulumi.Input<S3LogsConfigResponse?>? s3Logs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudWatchLogs':
          ?pulumi.Input.mapOptionalInputValue<
            CloudWatchLogsConfigResponse,
            Map<String, dynamic>
          >(cloudWatchLogs, (value) => value.toMap()),
      's3Logs':
          ?pulumi.Input.mapOptionalInputValue<
            S3LogsConfigResponse,
            Map<String, dynamic>
          >(s3Logs, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudWatchLogs: pulumi.decodeOptionalObjectInput(
        map['cloudWatchLogs'],
        CloudWatchLogsConfigResponse.fromMap,
      ),
      s3Logs: pulumi.decodeOptionalObjectInput(
        map['s3Logs'],
        S3LogsConfigResponse.fromMap,
      ),
    );
  }
}

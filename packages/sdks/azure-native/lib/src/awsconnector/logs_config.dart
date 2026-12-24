// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_watch_logs_config.dart';
import 's3_logs_config.dart';

/// Definition of LogsConfig
class const LogsConfig({
  /// &lt;p&gt; Information about CloudWatch Logs for a build project. CloudWatch Logs are enabled by default. &lt;/p&gt;
  final pulumi.Input<CloudWatchLogsConfig?>? cloudWatchLogs,

  /// &lt;p&gt; Information about logs built to an S3 bucket for a build project. S3 logs are not enabled by default. &lt;/p&gt;
  final pulumi.Input<S3LogsConfig?>? s3Logs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudWatchLogs':
          ?pulumi.Input.mapOptionalInputValue<
            CloudWatchLogsConfig,
            Map<String, dynamic>
          >(cloudWatchLogs, (value) => value.toMap()),
      's3Logs':
          ?pulumi.Input.mapOptionalInputValue<
            S3LogsConfig,
            Map<String, dynamic>
          >(s3Logs, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudWatchLogs: pulumi.decodeOptionalObjectInput(
        map['cloudWatchLogs'],
        CloudWatchLogsConfig.fromMap,
      ),
      s3Logs: pulumi.decodeOptionalObjectInput(
        map['s3Logs'],
        S3LogsConfig.fromMap,
      ),
    );
  }
}

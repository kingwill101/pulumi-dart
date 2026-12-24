// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_logs_config_cloudwatch_logs.dart';
import 'project_logs_config_s3_logs.dart';

class const ProjectLogsConfig({
  /// Configuration block. Detailed below.
  final pulumi.Input<ProjectLogsConfigCloudwatchLogs?>? cloudwatchLogs,

  /// Configuration block. Detailed below.
  final pulumi.Input<ProjectLogsConfigS3Logs?>? s3Logs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatchLogs':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectLogsConfigCloudwatchLogs,
            Map<String, dynamic>
          >(cloudwatchLogs, (value) => value.toMap()),
      's3Logs':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectLogsConfigS3Logs,
            Map<String, dynamic>
          >(s3Logs, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatchLogs: pulumi.decodeOptionalObjectInput(
        map['cloudwatchLogs'],
        ProjectLogsConfigCloudwatchLogs.fromMap,
      ),
      s3Logs: pulumi.decodeOptionalObjectInput(
        map['s3Logs'],
        ProjectLogsConfigS3Logs.fromMap,
      ),
    );
  }
}

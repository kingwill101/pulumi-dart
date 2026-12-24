// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProjectLogsConfigCloudwatchLogs({
  /// Group name of the logs in CloudWatch Logs.
  final pulumi.Input<String?>? groupName,

  /// Current status of logs in CloudWatch Logs for a build project. Valid values: `ENABLED`,
  /// `DISABLED`. Defaults to `ENABLED`.
  final pulumi.Input<String?>? status,

  /// Prefix of the log stream name of the logs in CloudWatch Logs.
  final pulumi.Input<String?>? streamName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupName': ?groupName,
      'status': ?status,
      'streamName': ?streamName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupName: pulumi.decodeOptionalInput(
        map['groupName'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      streamName: pulumi.decodeOptionalInput(
        map['streamName'],
        pulumi.decodeString,
      ),
    );
  }
}

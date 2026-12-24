// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of QueryLoggingConfig
class const QueryLoggingConfigResponse({
  /// The Amazon Resource Name (ARN) of the CloudWatch Logs log group that Amazon Route 53 is publishing logs to.
  final pulumi.Input<String?>? cloudWatchLogsLogGroupArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudWatchLogsLogGroupArn': ?cloudWatchLogsLogGroupArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudWatchLogsLogGroupArn: pulumi.decodeOptionalInput(
        map['cloudWatchLogsLogGroupArn'],
        pulumi.decodeString,
      ),
    );
  }
}

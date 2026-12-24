// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of awsLogsLogStream
class const AwsLogsLogStreamPropertiesResponse({
  /// The name of the log group where the log stream is created.
  final pulumi.Input<String?>? logGroupName,

  /// The name of the log stream. The name must be unique wihtin the log group.
  final pulumi.Input<String?>? logStreamName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logGroupName': ?logGroupName,
      'logStreamName': ?logStreamName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logGroupName: pulumi.decodeOptionalInput(
        map['logGroupName'],
        pulumi.decodeString,
      ),
      logStreamName: pulumi.decodeOptionalInput(
        map['logStreamName'],
        pulumi.decodeString,
      ),
    );
  }
}

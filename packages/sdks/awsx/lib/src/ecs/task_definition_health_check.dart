// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The health check command and associated configuration parameters for the container.
class const TaskDefinitionHealthCheck({
  /// A string array representing the command that the container runs to determine if it is healthy.
  final pulumi.Input<List<String>?>? command,

  /// The time period in seconds between each health check execution. You may specify between 5 and 300 seconds. The default value is 30 seconds.
  final pulumi.Input<int?>? interval,

  /// The number of times to retry a failed health check before the container is considered unhealthy. You may specify between 1 and 10 retries. The default value is three retries.
  final pulumi.Input<int?>? retries,

  /// The optional grace period within which to provide containers time to bootstrap before failed health checks count towards the maximum number of retries. You may specify between 0 and 300 seconds. The startPeriod is disabled by default.
  final pulumi.Input<int?>? startPeriod,

  /// The time period in seconds to wait for a health check to succeed before it is considered a failure. You may specify between 2 and 60 seconds. The default value is 5 seconds.
  final pulumi.Input<int?>? timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'command': ?command,
      'interval': ?interval,
      'retries': ?retries,
      'startPeriod': ?startPeriod,
      'timeout': ?timeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      command: pulumi.decodeOptionalInput(
        map['command'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      interval: pulumi.decodeOptionalInput(map['interval'], pulumi.decodeInt),
      retries: pulumi.decodeOptionalInput(map['retries'], pulumi.decodeInt),
      startPeriod: pulumi.decodeOptionalInput(
        map['startPeriod'],
        pulumi.decodeInt,
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeInt),
    );
  }
}

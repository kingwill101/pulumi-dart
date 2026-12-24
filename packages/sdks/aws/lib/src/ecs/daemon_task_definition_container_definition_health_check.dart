// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DaemonTaskDefinitionContainerDefinitionHealthCheck({
  /// String array representing the command that the container runs to determine if it is healthy.
  required final pulumi.Input<List<String>> commands,

  /// Time period in seconds between each health check execution. Valid range: 5–300.
  final pulumi.Input<int?>? interval,

  /// Number of times to retry a failed health check. Valid range: 1–10.
  final pulumi.Input<int?>? retries,

  /// Grace period in seconds to provide containers time to bootstrap. Valid range: 0–300.
  final pulumi.Input<int?>? startPeriod,

  /// Time period in seconds to wait for a health check to succeed. Valid range: 2–60.
  final pulumi.Input<int?>? timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commands': commands,
      'interval': ?interval,
      'retries': ?retries,
      'startPeriod': ?startPeriod,
      'timeout': ?timeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commands: pulumi.decodeInput(
        map['commands'],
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

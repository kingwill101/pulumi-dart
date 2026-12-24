// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DaemonTaskDefinitionContainerDefinitionRestartPolicy({
  /// Whether a restart policy is enabled for the container.
  required final pulumi.Input<bool> enabled,

  /// List of exit codes that Amazon ECS will ignore and not attempt a restart on. Maximum of 50.
  final pulumi.Input<List<int>?>? ignoredExitCodes,

  /// Period of time (in seconds) that the container must run for before a restart can be attempted. Valid range: 60–1800.
  final pulumi.Input<int?>? restartAttemptPeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'ignoredExitCodes': ?ignoredExitCodes,
      'restartAttemptPeriod': ?restartAttemptPeriod,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      ignoredExitCodes: pulumi.decodeOptionalInput(
        map['ignoredExitCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      restartAttemptPeriod: pulumi.decodeOptionalInput(
        map['restartAttemptPeriod'],
        pulumi.decodeInt,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecretRotationRotationRules({
  /// Number of days between automatic scheduled rotations of the secret. Either `automaticallyAfterDays` or `scheduleExpression` must be specified.
  final pulumi.Input<int?>? automaticallyAfterDays,

  /// The length of the rotation window in hours. For example, `3h` for a three hour window.
  final pulumi.Input<String?>? duration,

  /// `cron()` or `rate()` expression that defines the schedule for rotating your secret. Either `automaticallyAfterDays` or `scheduleExpression` must be specified.
  final pulumi.Input<String?>? scheduleExpression,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticallyAfterDays': ?automaticallyAfterDays,
      'duration': ?duration,
      'scheduleExpression': ?scheduleExpression,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticallyAfterDays: pulumi.decodeOptionalInput(
        map['automaticallyAfterDays'],
        pulumi.decodeInt,
      ),
      duration: pulumi.decodeOptionalInput(
        map['duration'],
        pulumi.decodeString,
      ),
      scheduleExpression: pulumi.decodeOptionalInput(
        map['scheduleExpression'],
        pulumi.decodeString,
      ),
    );
  }
}

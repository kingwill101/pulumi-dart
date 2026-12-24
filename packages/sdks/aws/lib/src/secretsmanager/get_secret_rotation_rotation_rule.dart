// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSecretRotationRotationRule({
  /// Number of days between automatic scheduled rotations of the secret.
  required final pulumi.Input<int> automaticallyAfterDays,

  /// Length of the rotation window in hours.
  required final pulumi.Input<String> duration,

  /// `cron()` or `rate()` expression that defines the schedule for rotating the secret.
  required final pulumi.Input<String> scheduleExpression,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticallyAfterDays': automaticallyAfterDays,
      'duration': duration,
      'scheduleExpression': scheduleExpression,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticallyAfterDays: pulumi.decodeInput(
        map['automaticallyAfterDays'],
        pulumi.decodeInt,
      ),
      duration: pulumi.decodeInput(map['duration'], pulumi.decodeString),
      scheduleExpression: pulumi.decodeInput(
        map['scheduleExpression'],
        pulumi.decodeString,
      ),
    );
  }
}

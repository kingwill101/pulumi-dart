// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BackupPlanBackupScheduleRpoConfigExclusionWindowStartTime({
  /// Hours of day in 24 hour format.
  final pulumi.Input<int?>? hours,

  /// Minutes of hour of day.
  final pulumi.Input<int?>? minutes,

  /// Fractions of seconds in nanoseconds.
  final pulumi.Input<int?>? nanos,

  /// Seconds of minutes of the time.
  final pulumi.Input<int?>? seconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hours': ?hours,
      'minutes': ?minutes,
      'nanos': ?nanos,
      'seconds': ?seconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hours: pulumi.decodeOptionalInput(map['hours'], pulumi.decodeInt),
      minutes: pulumi.decodeOptionalInput(map['minutes'], pulumi.decodeInt),
      nanos: pulumi.decodeOptionalInput(map['nanos'], pulumi.decodeInt),
      seconds: pulumi.decodeOptionalInput(map['seconds'], pulumi.decodeInt),
    );
  }
}

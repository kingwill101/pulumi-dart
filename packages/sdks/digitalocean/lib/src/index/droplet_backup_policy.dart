// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DropletBackupPolicy({
  /// The hour of the day that the backup window will start (`0`, `4`, `8`, `12`, `16`, `20`).
  final pulumi.Input<int?>? hour,

  /// The backup plan used for the Droplet. The plan can be either `daily` or `weekly`.
  final pulumi.Input<String?>? plan,

  /// The day of the week on which the backup will occur (`SUN`, `MON`, `TUE`, `WED`, `THU`, `FRI`, `SAT`).
  final pulumi.Input<String?>? weekday,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'hour': ?hour, 'plan': ?plan, 'weekday': ?weekday};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hour: pulumi.decodeOptionalInput(map['hour'], pulumi.decodeInt),
      plan: pulumi.decodeOptionalInput(map['plan'], pulumi.decodeString),
      weekday: pulumi.decodeOptionalInput(map['weekday'], pulumi.decodeString),
    );
  }
}

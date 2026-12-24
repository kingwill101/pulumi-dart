// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyVMBackup({
  /// Sets the backup frequency. Possible values are `Hourly`, `Daily` and `Weekly`.
  required final pulumi.Input<String> frequency,

  /// Duration of the backup window in hours. Possible values are between `4` and `24` This is used when `frequency` is `Hourly`.
  ///
  /// &gt; **Note:** `hourDuration` must be multiplier of `hourInterval`
  final pulumi.Input<int?>? hourDuration,

  /// Interval in hour at which backup is triggered. Possible values are `4`, `6`, `8` and `12`. This is used when `frequency` is `Hourly`.
  final pulumi.Input<int?>? hourInterval,

  /// The time of day to perform the backup in 24hour format.
  required final pulumi.Input<String> time,

  /// The days of the week to perform backups on. Must be one of `Sunday`, `Monday`, `Tuesday`, `Wednesday`, `Thursday`, `Friday` or `Saturday`. This is used when `frequency` is `Weekly`.
  final pulumi.Input<List<String>?>? weekdays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'frequency': frequency,
      'hourDuration': ?hourDuration,
      'hourInterval': ?hourInterval,
      'time': time,
      'weekdays': ?weekdays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      frequency: pulumi.decodeInput(map['frequency'], pulumi.decodeString),
      hourDuration: pulumi.decodeOptionalInput(
        map['hourDuration'],
        pulumi.decodeInt,
      ),
      hourInterval: pulumi.decodeOptionalInput(
        map['hourInterval'],
        pulumi.decodeInt,
      ),
      time: pulumi.decodeInput(map['time'], pulumi.decodeString),
      weekdays: pulumi.decodeOptionalInput(
        map['weekdays'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

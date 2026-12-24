// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyVMWorkloadProtectionPolicyBackup({
  /// The backup frequency for the VM Workload Backup Policy. Possible values are `Daily` and `Weekly`.
  final pulumi.Input<String?>? frequency,

  /// The backup frequency in minutes for the VM Workload Backup Policy. Possible values are `15`, `30`, `60`, `120`, `240`, `480`, `720` and `1440`.
  final pulumi.Input<int?>? frequencyInMinutes,

  /// The time of day to perform the backup in 24hour format.
  final pulumi.Input<String?>? time,

  /// The days of the week to perform backups on. Possible values are `Sunday`, `Monday`, `Tuesday`, `Wednesday`, `Thursday`, `Friday` or `Saturday`. This is used when `frequency` is `Weekly`.
  final pulumi.Input<List<String>?>? weekdays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'frequency': ?frequency,
      'frequencyInMinutes': ?frequencyInMinutes,
      'time': ?time,
      'weekdays': ?weekdays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      frequency: pulumi.decodeOptionalInput(
        map['frequency'],
        pulumi.decodeString,
      ),
      frequencyInMinutes: pulumi.decodeOptionalInput(
        map['frequencyInMinutes'],
        pulumi.decodeInt,
      ),
      time: pulumi.decodeOptionalInput(map['time'], pulumi.decodeString),
      weekdays: pulumi.decodeOptionalInput(
        map['weekdays'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

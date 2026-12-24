// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualMachineAutoBackupManualSchedule({
  /// A list of days on which backup can take place. Possible values are `Monday`, `Tuesday`, `Wednesday`, `Thursday`, `Friday`, `Saturday` and `Sunday`
  ///
  /// &gt; **Note:** `daysOfWeek` can only be specified when `manualSchedule` is set to `Weekly`
  final pulumi.Input<List<String>?>? daysOfWeeks,

  /// Frequency of full backups. Valid values include `Daily` or `Weekly`.
  required final pulumi.Input<String> fullBackupFrequency,

  /// Start hour of a given day during which full backups can take place. Valid values are from `0` to `23`.
  required final pulumi.Input<int> fullBackupStartHour,

  /// Duration of the time window of a given day during which full backups can take place, in hours. Valid values are between `1` and `23`.
  required final pulumi.Input<int> fullBackupWindowInHours,

  /// Frequency of log backups, in minutes. Valid values are from `5` to `60`.
  required final pulumi.Input<int> logBackupFrequencyInMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'daysOfWeeks': ?daysOfWeeks,
      'fullBackupFrequency': fullBackupFrequency,
      'fullBackupStartHour': fullBackupStartHour,
      'fullBackupWindowInHours': fullBackupWindowInHours,
      'logBackupFrequencyInMinutes': logBackupFrequencyInMinutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      daysOfWeeks: pulumi.decodeOptionalInput(
        map['daysOfWeeks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fullBackupFrequency: pulumi.decodeInput(
        map['fullBackupFrequency'],
        pulumi.decodeString,
      ),
      fullBackupStartHour: pulumi.decodeInput(
        map['fullBackupStartHour'],
        pulumi.decodeInt,
      ),
      fullBackupWindowInHours: pulumi.decodeInput(
        map['fullBackupWindowInHours'],
        pulumi.decodeInt,
      ),
      logBackupFrequencyInMinutes: pulumi.decodeInput(
        map['logBackupFrequencyInMinutes'],
        pulumi.decodeInt,
      ),
    );
  }
}

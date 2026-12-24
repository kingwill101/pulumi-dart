// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BackupPolicyDataLakeStorageRetentionRule({
  /// Specifies the absolute criteria for the retention rule. Possible values include `AllBackup`, `FirstOfDay`, `FirstOfWeek`, `FirstOfMonth`, and `FirstOfYear`. These values mean the first successful backup of the day/week/month/year. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? absoluteCriteria,

  /// Specifies a list of days of the week on which the retention rule applies. Possible values include `Monday`, `Tuesday`, `Wednesday`, `Thursday`, `Friday`, `Saturday`, and `Sunday`. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? daysOfWeeks,

  /// The retention duration up to which the backups are to be retained in the data stores. It should follow `ISO 8601` duration format. Changing this forces a new resource to be created.
  required final pulumi.Input<String> duration,

  /// Specifies a list of months of the year on which the retention rule applies. Possible values include `January`, `February`, `March`, `April`, `May`, `June`, `July`, `August`, `September`, `October`, `November`, and `December`. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? monthsOfYears,

  /// Specifies the name of the retention rule. Changing this forces a new resource to be created.
  required final pulumi.Input<String> name,

  /// Specifies a list of backup times for backup in the `RFC3339` format. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** At least one of `absoluteCriteria` or `daysOfWeek` must be specified. `weeksOfMonth` and `monthsOfYear` are optional and can be supplied together. Multiple intervals may be set using multiple `retentionRule` blocks.
  final pulumi.Input<List<String>?>? scheduledBackupTimes,

  /// Specifies a list of weeks of the month on which the retention rule applies. Possible values include `First`, `Second`, `Third`, `Fourth`, and `Last`. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? weeksOfMonths,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'absoluteCriteria': ?absoluteCriteria,
      'daysOfWeeks': ?daysOfWeeks,
      'duration': duration,
      'monthsOfYears': ?monthsOfYears,
      'name': name,
      'scheduledBackupTimes': ?scheduledBackupTimes,
      'weeksOfMonths': ?weeksOfMonths,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      absoluteCriteria: pulumi.decodeOptionalInput(
        map['absoluteCriteria'],
        pulumi.decodeString,
      ),
      daysOfWeeks: pulumi.decodeOptionalInput(
        map['daysOfWeeks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      duration: pulumi.decodeInput(map['duration'], pulumi.decodeString),
      monthsOfYears: pulumi.decodeOptionalInput(
        map['monthsOfYears'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      scheduledBackupTimes: pulumi.decodeOptionalInput(
        map['scheduledBackupTimes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      weeksOfMonths: pulumi.decodeOptionalInput(
        map['weeksOfMonths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines scheduling parameters for automatically creating Backups via this BackupPlan.
class const ScheduleResponse({
  /// Optional. A standard [cron](https://wikipedia.com/wiki/cron) string that defines a repeating schedule for creating Backups via this BackupPlan. This is mutually exclusive with the rpo_config field since at most one schedule can be defined for a BackupPlan. If this is defined, then backup_retain_days must also be defined. Default (empty): no automatic backup creation will occur.
  required final pulumi.Input<String> cronSchedule,

  /// Optional. This flag denotes whether automatic Backup creation is paused for this BackupPlan. Default: False
  required final pulumi.Input<bool> paused,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cronSchedule': cronSchedule, 'paused': paused};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cronSchedule: pulumi.decodeInput(
        map['cronSchedule'],
        pulumi.decodeString,
      ),
      paused: pulumi.decodeInput(map['paused'], pulumi.decodeBool),
    );
  }
}

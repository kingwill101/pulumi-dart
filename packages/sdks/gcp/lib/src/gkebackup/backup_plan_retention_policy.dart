// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BackupPlanRetentionPolicy({
  /// Minimum age for a Backup created via this BackupPlan (in days).
  /// Must be an integer value between 0-90 (inclusive).
  /// A Backup created under this BackupPlan will not be deletable
  /// until it reaches Backup's (create time + backup_delete_lock_days).
  /// Updating this field of a BackupPlan does not affect existing Backups.
  /// Backups created after a successful update will inherit this new value.
  final pulumi.Input<int?>? backupDeleteLockDays,

  /// The default maximum age of a Backup created via this BackupPlan.
  /// This field MUST be an integer value &gt;= 0 and &lt;= 365. If specified,
  /// a Backup created under this BackupPlan will be automatically deleted
  /// after its age reaches (createTime + backupRetainDays).
  /// If not specified, Backups created under this BackupPlan will NOT be
  /// subject to automatic deletion. Updating this field does NOT affect
  /// existing Backups under it. Backups created AFTER a successful update
  /// will automatically pick up the new value.
  /// NOTE: backupRetainDays must be &gt;= backupDeleteLockDays.
  /// If cronSchedule is defined, then this must be &lt;= 360 * the creation interval.
  /// If rpoConfig is defined, then this must be
  /// &lt;= 360 * targetRpoMinutes/(1440minutes/day)
  final pulumi.Input<int?>? backupRetainDays,

  /// This flag denotes whether the retention policy of this BackupPlan is locked.
  /// If set to True, no further update is allowed on this policy, including
  /// the locked field itself.
  final pulumi.Input<bool?>? locked,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupDeleteLockDays': ?backupDeleteLockDays,
      'backupRetainDays': ?backupRetainDays,
      'locked': ?locked,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupDeleteLockDays: pulumi.decodeOptionalInput(
        map['backupDeleteLockDays'],
        pulumi.decodeInt,
      ),
      backupRetainDays: pulumi.decodeOptionalInput(
        map['backupRetainDays'],
        pulumi.decodeInt,
      ),
      locked: pulumi.decodeOptionalInput(map['locked'], pulumi.decodeBool),
    );
  }
}

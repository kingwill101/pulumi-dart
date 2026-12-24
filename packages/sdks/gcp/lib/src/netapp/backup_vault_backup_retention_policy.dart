// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BackupVaultBackupRetentionPolicy({
  /// Minimum retention duration in days for backups in the backup vault.
  required final pulumi.Input<int> backupMinimumEnforcedRetentionDays,

  /// Indicates if the daily backups are immutable. At least one of daily_backup_immutable, weekly_backup_immutable, monthlyBackupImmutable and manualBackupImmutable must be true.
  final pulumi.Input<bool?>? dailyBackupImmutable,

  /// Indicates if the manual backups are immutable. At least one of daily_backup_immutable, weekly_backup_immutable, monthlyBackupImmutable and manualBackupImmutable must be true.
  final pulumi.Input<bool?>? manualBackupImmutable,

  /// Indicates if the monthly backups are immutable. At least one of daily_backup_immutable, weekly_backup_immutable, monthlyBackupImmutable and manualBackupImmutable must be true.
  final pulumi.Input<bool?>? monthlyBackupImmutable,

  /// Indicates if the weekly backups are immutable. At least one of daily_backup_immutable, weekly_backup_immutable, monthlyBackupImmutable and manualBackupImmutable must be true.
  final pulumi.Input<bool?>? weeklyBackupImmutable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupMinimumEnforcedRetentionDays': backupMinimumEnforcedRetentionDays,
      'dailyBackupImmutable': ?dailyBackupImmutable,
      'manualBackupImmutable': ?manualBackupImmutable,
      'monthlyBackupImmutable': ?monthlyBackupImmutable,
      'weeklyBackupImmutable': ?weeklyBackupImmutable,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupMinimumEnforcedRetentionDays: pulumi.decodeInput(
        map['backupMinimumEnforcedRetentionDays'],
        pulumi.decodeInt,
      ),
      dailyBackupImmutable: pulumi.decodeOptionalInput(
        map['dailyBackupImmutable'],
        pulumi.decodeBool,
      ),
      manualBackupImmutable: pulumi.decodeOptionalInput(
        map['manualBackupImmutable'],
        pulumi.decodeBool,
      ),
      monthlyBackupImmutable: pulumi.decodeOptionalInput(
        map['monthlyBackupImmutable'],
        pulumi.decodeBool,
      ),
      weeklyBackupImmutable: pulumi.decodeOptionalInput(
        map['weeklyBackupImmutable'],
        pulumi.decodeBool,
      ),
    );
  }
}

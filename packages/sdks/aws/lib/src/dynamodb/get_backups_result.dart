// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_backups_backup_summary.dart';

/// Result data returned by getBackups.
class const GetBackupsResult({
  /// List of backups. See below.
  final List<GetBackupsBackupSummary>? backupSummaries,

  /// BackupType: `USER`, `SYSTEM`, `AWS_BACKUP`.
  final String? backupType,
  final String? region,

  /// Name of the table.
  final String? tableName,
  final String? timeRangeLowerBound,
  final String? timeRangeUpperBound,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupSummaries': ?switch (backupSummaries) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBackupsBackupSummary,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'backupType': ?backupType,
      'region': ?region,
      'tableName': ?tableName,
      'timeRangeLowerBound': ?timeRangeLowerBound,
      'timeRangeUpperBound': ?timeRangeUpperBound,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupSummaries: pulumi.decodeOptional(
        map['backupSummaries'],
        (value) =>
            pulumi.decodeObjectList(value, GetBackupsBackupSummary.fromMap),
      ),
      backupType: pulumi.decodeOptional(map['backupType'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tableName: pulumi.decodeOptional(map['tableName'], pulumi.decodeString),
      timeRangeLowerBound: pulumi.decodeOptional(
        map['timeRangeLowerBound'],
        pulumi.decodeString,
      ),
      timeRangeUpperBound: pulumi.decodeOptional(
        map['timeRangeUpperBound'],
        pulumi.decodeString,
      ),
    );
  }
}

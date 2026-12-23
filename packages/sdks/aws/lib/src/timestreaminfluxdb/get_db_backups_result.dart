// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'get_db_backups_backup.dart';

/// Result data returned by getDbBackups.
class GetDbBackupsResult {
  /// List of backups. See `backups` Block below.
  final List<GetDbBackupsBackup>? backups;
  /// ID of the DB resource that the backup was created from.
  final String? dbResourceId;
  final String? region;

  /// Creates a new [GetDbBackupsResult].
  /// [backups] List of backups. See `backups` Block below.
  /// [dbResourceId] ID of the DB resource that the backup was created from.
  /// [region] Optional.
  const GetDbBackupsResult({
    this.backups,
    this.dbResourceId,
    this.region,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backups': ?(() { final guardedValue = backups; if (guardedValue == null) return null; return pulumi.Input.encodeList<GetDbBackupsBackup, Map<String, dynamic>>(guardedValue, (value) => value.toMap()); })(),
      'dbResourceId': ?dbResourceId,
      'region': ?region,
    };
  }

  factory GetDbBackupsResult.fromMap(Map<String, dynamic> map) {
    return GetDbBackupsResult(
      backups: (() { final guardedValue = map['backups']; if (guardedValue == null) return null; return pulumi.Input.decodeList<GetDbBackupsBackup>(guardedValue, (value) => GetDbBackupsBackup.fromMap((value as Map).cast<String, dynamic>())); })(),
      dbResourceId: (() { final guardedValue = map['dbResourceId']; if (guardedValue == null) return null; return guardedValue as String; })(),
      region: (() { final guardedValue = map['region']; if (guardedValue == null) return null; return guardedValue as String; })(),
    );
  }
}

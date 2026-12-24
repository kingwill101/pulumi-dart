// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_db_backups_backup.dart';

/// Result data returned by getDbBackups.
class const GetDbBackupsResult({
  /// List of backups. See `backups` Block below.
  final List<GetDbBackupsBackup>? backups,

  /// ID of the DB resource that the backup was created from.
  final String? dbResourceId,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backups': ?switch (backups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDbBackupsBackup, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'dbResourceId': ?dbResourceId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backups: pulumi.decodeOptional(
        map['backups'],
        (value) => pulumi.decodeObjectList(value, GetDbBackupsBackup.fromMap),
      ),
      dbResourceId: pulumi.decodeOptional(
        map['dbResourceId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}

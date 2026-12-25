import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_postgresql_backups_backup.dart';

/// Result data returned by getPostgresqlBackups.
class const GetPostgresqlBackupsResult({
  final List<GetPostgresqlBackupsBackup>? backups,
  final String? databaseId,
  final String? projectId,
  final List<String>? queries,
  final int? total,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backups': ?switch (backups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPostgresqlBackupsBackup,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'databaseId': ?databaseId,
      'projectId': ?projectId,
      'queries': ?queries,
      'total': ?total,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backups: pulumi.decodeOptional(
        map['backups'],
        (value) =>
            pulumi.decodeObjectList(value, GetPostgresqlBackupsBackup.fromMap),
      ),
      databaseId: pulumi.decodeOptional(map['databaseId'], pulumi.decodeString),
      projectId: pulumi.decodeOptional(map['projectId'], pulumi.decodeString),
      queries: pulumi.decodeOptional(
        map['queries'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      total: pulumi.decodeOptional(map['total'], pulumi.decodeInt),
    );
  }
}

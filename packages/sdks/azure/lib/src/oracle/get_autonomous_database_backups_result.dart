// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_autonomous_database_backups_autonomous_database_backup.dart';

/// Result data returned by getAutonomousDatabaseBackups.
class const GetAutonomousDatabaseBackupsResult({
  /// An `autonomousDatabaseBackups` block as defined below.
  final List<GetAutonomousDatabaseBackupsAutonomousDatabaseBackup>?
  autonomousDatabaseBackups,
  final String? autonomousDatabaseId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autonomousDatabaseBackups': ?switch (autonomousDatabaseBackups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAutonomousDatabaseBackupsAutonomousDatabaseBackup,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'autonomousDatabaseId': ?autonomousDatabaseId,
      'id': ?id,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autonomousDatabaseBackups: pulumi.decodeOptional(
        map['autonomousDatabaseBackups'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAutonomousDatabaseBackupsAutonomousDatabaseBackup.fromMap,
        ),
      ),
      autonomousDatabaseId: pulumi.decodeOptional(
        map['autonomousDatabaseId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
    );
  }
}

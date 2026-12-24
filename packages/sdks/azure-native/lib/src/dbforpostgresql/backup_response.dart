// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Backup properties of a server.
class BackupResponse {
  /// Backup retention days for the server.
  final pulumi.Input<int?>? backupRetentionDays;

  /// Earliest restore point time (ISO8601 format) for a server.
  final pulumi.Input<String> earliestRestoreDate;

  /// Indicates if the server is configured to create geographically redundant backups.
  final pulumi.Input<String?>? geoRedundantBackup;

  /// Creates a new [BackupResponse].
  /// [backupRetentionDays] Backup retention days for the server.
  /// [earliestRestoreDate] Earliest restore point time (ISO8601 format) for a server.
  /// [geoRedundantBackup] Indicates if the server is configured to create geographically redundant backups.
  new({
    pulumi.Input<int?>? backupRetentionDays,
    required this.earliestRestoreDate,
    pulumi.Input<String?>? geoRedundantBackup,
  }) : backupRetentionDays = backupRetentionDays ?? pulumi.Input.fromValue(7),
       geoRedundantBackup =
           geoRedundantBackup ?? pulumi.Input.fromValue('Disabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupRetentionDays': ?backupRetentionDays,
      'earliestRestoreDate': earliestRestoreDate,
      'geoRedundantBackup': ?geoRedundantBackup,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupRetentionDays: pulumi.decodeOptionalInput(
        map['backupRetentionDays'],
        pulumi.decodeInt,
      ),
      earliestRestoreDate: pulumi.decodeInput(
        map['earliestRestoreDate'],
        pulumi.decodeString,
      ),
      geoRedundantBackup: pulumi.decodeOptionalInput(
        map['geoRedundantBackup'],
        pulumi.decodeString,
      ),
    );
  }
}

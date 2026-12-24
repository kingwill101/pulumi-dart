// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Storage Profile properties of a server
class BackupResponse {
  /// Backup interval hours for the server.
  final pulumi.Input<int?>? backupIntervalHours;

  /// Backup retention days for the server.
  final pulumi.Input<int?>? backupRetentionDays;

  /// Earliest restore point creation time (ISO8601 format)
  final pulumi.Input<String> earliestRestoreDate;

  /// Whether or not geo redundant backup is enabled.
  final pulumi.Input<String?>? geoRedundantBackup;

  /// Creates a new [BackupResponse].
  /// [backupIntervalHours] Backup interval hours for the server.
  /// [backupRetentionDays] Backup retention days for the server.
  /// [earliestRestoreDate] Earliest restore point creation time (ISO8601 format)
  /// [geoRedundantBackup] Whether or not geo redundant backup is enabled.
  new({
    this.backupIntervalHours,
    this.backupRetentionDays,
    required this.earliestRestoreDate,
    pulumi.Input<String?>? geoRedundantBackup,
  }) : geoRedundantBackup =
           geoRedundantBackup ?? pulumi.Input.fromValue('Disabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupIntervalHours': ?backupIntervalHours,
      'backupRetentionDays': ?backupRetentionDays,
      'earliestRestoreDate': earliestRestoreDate,
      'geoRedundantBackup': ?geoRedundantBackup,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupIntervalHours: pulumi.decodeOptionalInput(
        map['backupIntervalHours'],
        pulumi.decodeInt,
      ),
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

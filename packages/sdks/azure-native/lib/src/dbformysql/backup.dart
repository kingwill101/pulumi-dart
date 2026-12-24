// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Storage Profile properties of a server
class Backup {
  /// Backup interval hours for the server.
  final pulumi.Input<int?>? backupIntervalHours;

  /// Backup retention days for the server.
  final pulumi.Input<int?>? backupRetentionDays;

  /// Whether or not geo redundant backup is enabled.
  final pulumi.Input<dynamic>? geoRedundantBackup;

  /// Creates a new [Backup].
  /// [backupIntervalHours] Backup interval hours for the server.
  /// [backupRetentionDays] Backup retention days for the server.
  /// [geoRedundantBackup] Whether or not geo redundant backup is enabled.
  new({
    this.backupIntervalHours,
    this.backupRetentionDays,
    pulumi.Input<dynamic>? geoRedundantBackup,
  }) : geoRedundantBackup =
           geoRedundantBackup ?? pulumi.Input.fromValue('Disabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupIntervalHours': ?backupIntervalHours,
      'backupRetentionDays': ?backupRetentionDays,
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
      geoRedundantBackup: pulumi.decodeOptionalInput(
        map['geoRedundantBackup'],
        (value) => value,
      ),
    );
  }
}

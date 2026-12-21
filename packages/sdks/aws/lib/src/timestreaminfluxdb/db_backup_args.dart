// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'db_backup_timeouts.dart';

/// {@template pulumi_timestreaminfluxdb_db_backup_db_backup_args_doc}
/// The set of arguments for DbBackup.
/// {@endtemplate}
/// {@macro pulumi_timestreaminfluxdb_db_backup_db_backup_args_doc}
class DbBackupArgs {
  /// ID of the DB instance or DB cluster to back up.
  final pulumi.Input<String> dbResourceId;
  /// Name of the backup. Must be unique within the account and Region.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region;
  /// Number of days to retain the backup. Valid values are `1` to `3650`.
  final pulumi.Input<int?>? retentionDays;
  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags;
  final pulumi.Input<DbBackupTimeouts?>? timeouts;

  /// Creates a new [DbBackupArgs].
  /// [dbResourceId] ID of the DB instance or DB cluster to back up.
  /// [name] Name of the backup. Must be unique within the account and Region.
  /// [region] Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  /// [retentionDays] Number of days to retain the backup. Valid values are `1` to `3650`.
  /// [tags] Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  /// [timeouts] Optional.
  const DbBackupArgs({
    required this.dbResourceId,
    this.name,
    this.region,
    this.retentionDays,
    this.tags,
    this.timeouts,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbResourceId': dbResourceId,
      'name': ?name,
      'region': ?region,
      'retentionDays': ?retentionDays,
      'tags': ?tags,
      'timeouts': ?pulumi.Input.mapOptionalInputValue<DbBackupTimeouts, Map<String, dynamic>>(timeouts, (value) => value.toMap()),
    };
  }

  factory DbBackupArgs.fromMap(Map<String, dynamic> map) {
    return DbBackupArgs(
      dbResourceId: pulumi.Input.fromValue(map['dbResourceId'] as String),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      region: (() { final guardedValue = map['region']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      retentionDays: (() { final guardedValue = map['retentionDays']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      tags: (() { final guardedValue = map['tags']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as Map).cast<String, String>()); })(),
      timeouts: (() { final guardedValue = map['timeouts']; if (guardedValue == null) return null; return pulumi.Input.fromValue(DbBackupTimeouts.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
    );
  }
}

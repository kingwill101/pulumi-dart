// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'db_backup_timeouts.dart';

/// {@template pulumi_timestreaminfluxdb_db_backup_db_backup_args_doc}
/// The set of arguments for DbBackup.
/// {@endtemplate}
/// {@macro pulumi_timestreaminfluxdb_db_backup_db_backup_args_doc}
class const DbBackupArgs({
  /// ID of the DB instance or DB cluster to back up.
  required final pulumi.Input<String> dbResourceId,

  /// Name of the backup. Must be unique within the account and Region.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Number of days to retain the backup. Valid values are `1` to `3650`.
  final pulumi.Input<int?>? retentionDays,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<DbBackupTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbResourceId': dbResourceId,
      'name': ?name,
      'region': ?region,
      'retentionDays': ?retentionDays,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            DbBackupTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbResourceId: pulumi.decodeInput(
        map['dbResourceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      retentionDays: pulumi.decodeOptionalInput(
        map['retentionDays'],
        pulumi.decodeInt,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        DbBackupTimeouts.fromMap,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_timestreaminfluxdb_get_db_backups_get_db_backups_args_doc}
/// Arguments for getDbBackups.
/// {@endtemplate}
/// {@macro pulumi_timestreaminfluxdb_get_db_backups_get_db_backups_args_doc}
class GetDbBackupsArgs {
  /// ID of the DB instance or DB cluster to list backups for. If omitted, all backups in the account and Region are returned.
  final pulumi.Input<String?>? dbResourceId;
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region;

  /// Creates a new [GetDbBackupsArgs].
  /// [dbResourceId] ID of the DB instance or DB cluster to list backups for. If omitted, all backups in the account and Region are returned.
  /// [region] Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  const GetDbBackupsArgs({
    this.dbResourceId,
    this.region,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbResourceId': ?dbResourceId,
      'region': ?region,
    };
  }

  factory GetDbBackupsArgs.fromMap(Map<String, dynamic> map) {
    return GetDbBackupsArgs(
      dbResourceId: (() { final guardedValue = map['dbResourceId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      region: (() { final guardedValue = map['region']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}

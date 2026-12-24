// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dynamodb_get_backups_get_backups_args_doc}
/// Arguments for getBackups.
/// {@endtemplate}
/// {@macro pulumi_dynamodb_get_backups_get_backups_args_doc}
class const GetBackupsArgs({
  /// Backup type. Valid values: `USER`, `SYSTEM`, `AWS_BACKUP`, `ALL`.
  final pulumi.Input<String?>? backupType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Name of the table to list backups for.
  final pulumi.Input<String?>? tableName,

  /// Only backups created after this time are listed. Time must be in RFC3339 format.
  final pulumi.Input<String?>? timeRangeLowerBound,

  /// Only backups created before this time are listed. Time must be in RFC3339 format.
  final pulumi.Input<String?>? timeRangeUpperBound,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupType': ?backupType,
      'region': ?region,
      'tableName': ?tableName,
      'timeRangeLowerBound': ?timeRangeLowerBound,
      'timeRangeUpperBound': ?timeRangeUpperBound,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupType: pulumi.decodeOptionalInput(
        map['backupType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tableName: pulumi.decodeOptionalInput(
        map['tableName'],
        pulumi.decodeString,
      ),
      timeRangeLowerBound: pulumi.decodeOptionalInput(
        map['timeRangeLowerBound'],
        pulumi.decodeString,
      ),
      timeRangeUpperBound: pulumi.decodeOptionalInput(
        map['timeRangeUpperBound'],
        pulumi.decodeString,
      ),
    );
  }
}

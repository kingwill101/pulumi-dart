// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The backup profile for the SQL server.
class const BackupPolicyResponse({
  /// The differential backup interval in hours.
  final pulumi.Input<int?>? differentialBackupHours,

  /// The value indicating days between full backups.
  final pulumi.Input<int?>? fullBackupDays,

  /// The retention period for all the databases in this managed instance.
  final pulumi.Input<int?>? retentionPeriodDays,

  /// The value indicating minutes between transaction log backups.
  final pulumi.Input<int?>? transactionLogBackupMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'differentialBackupHours': ?differentialBackupHours,
      'fullBackupDays': ?fullBackupDays,
      'retentionPeriodDays': ?retentionPeriodDays,
      'transactionLogBackupMinutes': ?transactionLogBackupMinutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      differentialBackupHours: pulumi.decodeOptionalInput(
        map['differentialBackupHours'],
        pulumi.decodeInt,
      ),
      fullBackupDays: pulumi.decodeOptionalInput(
        map['fullBackupDays'],
        pulumi.decodeInt,
      ),
      retentionPeriodDays: pulumi.decodeOptionalInput(
        map['retentionPeriodDays'],
        pulumi.decodeInt,
      ),
      transactionLogBackupMinutes: pulumi.decodeOptionalInput(
        map['transactionLogBackupMinutes'],
        pulumi.decodeInt,
      ),
    );
  }
}

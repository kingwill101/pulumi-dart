// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDatabaseInstancesInstanceSettingFinalBackupConfig({
  /// When this parameter is set to true, the final backup is enabled for the instance
  required final pulumi.Input<bool> enabled,

  /// The number of days to retain the final backup after the instance deletion. The valid range is between 1 and 365. For instances managed by BackupDR, the valid range is between 1 day and 99 years. The final backup will be purged at (time_of_instance_deletion + retention_days).
  required final pulumi.Input<int> retentionDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'retentionDays': retentionDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      retentionDays: pulumi.decodeInput(map['retentionDays'], pulumi.decodeInt),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDatabaseInstancesInstanceSettingBackupConfigurationBackupRetentionSetting({
  /// Number of backups to retain.
  required final pulumi.Input<int> retainedBackups,

  /// The unit that 'retainedBackups' represents. Defaults to COUNT
  required final pulumi.Input<String> retentionUnit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'retainedBackups': retainedBackups,
      'retentionUnit': retentionUnit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      retainedBackups: pulumi.decodeInput(
        map['retainedBackups'],
        pulumi.decodeInt,
      ),
      retentionUnit: pulumi.decodeInput(
        map['retentionUnit'],
        pulumi.decodeString,
      ),
    );
  }
}

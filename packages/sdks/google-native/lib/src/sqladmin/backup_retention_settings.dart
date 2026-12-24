// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_retention_settings_retention_unit.dart';

/// We currently only support backup retention by specifying the number of backups we will retain.
class const BackupRetentionSettings({
  /// Depending on the value of retention_unit, this is used to determine if a backup needs to be deleted. If retention_unit is 'COUNT', we will retain this many backups.
  final pulumi.Input<int?>? retainedBackups,

  /// The unit that 'retained_backups' represents.
  final pulumi.Input<BackupRetentionSettingsRetentionUnit?>? retentionUnit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'retainedBackups': ?retainedBackups,
      'retentionUnit':
          ?pulumi.Input.mapOptionalInputValue<
            BackupRetentionSettingsRetentionUnit,
            String
          >(retentionUnit, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      retainedBackups: pulumi.decodeOptionalInput(
        map['retainedBackups'],
        pulumi.decodeInt,
      ),
      retentionUnit: pulumi.decodeEnumOptionalInput(
        map['retentionUnit'],
        BackupRetentionSettingsRetentionUnit.fromValue,
      ),
    );
  }
}

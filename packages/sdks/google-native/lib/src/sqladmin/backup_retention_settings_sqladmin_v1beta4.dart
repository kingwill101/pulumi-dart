// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_retention_settings_retention_unit_sqladmin_v1beta4.dart';

/// We currently only support backup retention by specifying the number of backups we will retain.
class const BackupRetentionSettingsSqladminV1beta4({
  /// Depending on the value of retention_unit, this is used to determine if a backup needs to be deleted. If retention_unit is 'COUNT', we will retain this many backups.
  final pulumi.Input<int?>? retainedBackups,

  /// The unit that 'retained_backups' represents.
  final pulumi.Input<BackupRetentionSettingsRetentionUnitSqladminV1beta4?>?
  retentionUnit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'retainedBackups': ?retainedBackups,
      'retentionUnit':
          ?pulumi.Input.mapOptionalInputValue<
            BackupRetentionSettingsRetentionUnitSqladminV1beta4,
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
        BackupRetentionSettingsRetentionUnitSqladminV1beta4.fromValue,
      ),
    );
  }
}

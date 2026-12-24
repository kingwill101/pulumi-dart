// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_schedule.dart';
import 'database_backup_setting.dart';

/// {@template pulumi_web_list_web_app_backup_status_secrets_slot_args_doc}
/// Arguments for listWebAppBackupStatusSecretsSlot.
/// {@endtemplate}
/// {@macro pulumi_web_list_web_app_backup_status_secrets_slot_args_doc}
class const ListWebAppBackupStatusSecretsSlotArgs({
  /// ID of the backup.
  required final pulumi.Input<String> backupId,

  /// Name of the backup.
  final pulumi.Input<String?>? backupName,

  /// Schedule for the backup if it is executed periodically.
  final pulumi.Input<BackupSchedule?>? backupSchedule,

  /// Databases included in the backup.
  final pulumi.Input<List<DatabaseBackupSetting>?>? databases,

  /// True if the backup schedule is enabled (must be included in that case), false if the backup schedule should be disabled.
  final pulumi.Input<bool?>? enabled,

  /// Kind of resource.
  final pulumi.Input<String?>? kind,

  /// Name of the app.
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the deployment slot. If a slot is not specified, the API will get a backup of the production slot.
  required final pulumi.Input<String> slot,

  /// SAS URL to the container.
  required final pulumi.Input<String> storageAccountUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupId': backupId,
      'backupName': ?backupName,
      'backupSchedule':
          ?pulumi.Input.mapOptionalInputValue<
            BackupSchedule,
            Map<String, dynamic>
          >(backupSchedule, (value) => value.toMap()),
      'databases':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatabaseBackupSetting>,
            List<Map<String, dynamic>>
          >(
            databases,
            (value) =>
                pulumi.Input.encodeList<
                  DatabaseBackupSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enabled': ?enabled,
      'kind': ?kind,
      'name': name,
      'resourceGroupName': resourceGroupName,
      'slot': slot,
      'storageAccountUrl': storageAccountUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupId: pulumi.decodeInput(map['backupId'], pulumi.decodeString),
      backupName: pulumi.decodeOptionalInput(
        map['backupName'],
        pulumi.decodeString,
      ),
      backupSchedule: pulumi.decodeOptionalObjectInput(
        map['backupSchedule'],
        BackupSchedule.fromMap,
      ),
      databases: pulumi.decodeOptionalInput(
        map['databases'],
        (value) =>
            pulumi.decodeObjectList(value, DatabaseBackupSetting.fromMap),
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      slot: pulumi.decodeInput(map['slot'], pulumi.decodeString),
      storageAccountUrl: pulumi.decodeInput(
        map['storageAccountUrl'],
        pulumi.decodeString,
      ),
    );
  }
}

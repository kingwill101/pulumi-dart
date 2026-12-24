// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_schedule_response.dart';
import 'database_backup_setting_response.dart';

/// Result data returned by listWebAppBackupConfigurationSlot.
class const ListWebAppBackupConfigurationSlotResult({
  /// Name of the backup.
  final String? backupName,

  /// Schedule for the backup if it is executed periodically.
  final BackupScheduleResponse? backupSchedule,

  /// Databases included in the backup.
  final List<DatabaseBackupSettingResponse>? databases,

  /// True if the backup schedule is enabled (must be included in that case), false if the backup schedule should be disabled.
  final bool? enabled,

  /// Resource Id.
  final String? id,

  /// Kind of resource.
  final String? kind,

  /// Resource Name.
  final String? name,

  /// SAS URL to the container.
  final String? storageAccountUrl,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupName': ?backupName,
      'backupSchedule': ?backupSchedule?.toMap(),
      'databases': ?switch (databases) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            DatabaseBackupSettingResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'enabled': ?enabled,
      'id': ?id,
      'kind': ?kind,
      'name': ?name,
      'storageAccountUrl': ?storageAccountUrl,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupName: pulumi.decodeOptional(map['backupName'], pulumi.decodeString),
      backupSchedule: pulumi.decodeNullableObject(
        map['backupSchedule'],
        BackupScheduleResponse.fromMap,
      ),
      databases: pulumi.decodeOptional(
        map['databases'],
        (value) => pulumi.decodeObjectList(
          value,
          DatabaseBackupSettingResponse.fromMap,
        ),
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      storageAccountUrl: pulumi.decodeOptional(
        map['storageAccountUrl'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

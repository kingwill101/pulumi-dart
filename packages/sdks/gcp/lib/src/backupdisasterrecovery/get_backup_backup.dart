// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_backup_backup_compute_instance_backup_property.dart';
import 'get_backup_backup_disk_backup_property.dart';

class const GetBackupBackup({
  /// Id of the requesting object, Backup.
  required final pulumi.Input<String> backupId,

  /// The ID of the Backup Vault of the Data Source in which the Backup belongs.
  required final pulumi.Input<String> backupVaultId,

  /// Compute instance related properties of the backup.
  required final pulumi.Input<
    List<GetBackupBackupComputeInstanceBackupProperty>
  >
  computeInstanceBackupProperties,

  /// The time when the backup was created.
  required final pulumi.Input<String> createTime,

  /// The ID of the Data Source in which the Backup belongs.
  required final pulumi.Input<String> dataSourceId,

  /// Disk related properties of the backup.
  required final pulumi.Input<List<GetBackupBackupDiskBackupProperty>>
  diskBackupProperties,

  /// The location in which the Backup belongs.
  required final pulumi.Input<String> location,

  /// Name of the resource.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupId': backupId,
      'backupVaultId': backupVaultId,
      'computeInstanceBackupProperties':
          pulumi.Input.mapInputValue<
            List<GetBackupBackupComputeInstanceBackupProperty>,
            List<Map<String, dynamic>>
          >(
            computeInstanceBackupProperties,
            (value) =>
                pulumi.Input.encodeList<
                  GetBackupBackupComputeInstanceBackupProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createTime': createTime,
      'dataSourceId': dataSourceId,
      'diskBackupProperties':
          pulumi.Input.mapInputValue<
            List<GetBackupBackupDiskBackupProperty>,
            List<Map<String, dynamic>>
          >(
            diskBackupProperties,
            (value) =>
                pulumi.Input.encodeList<
                  GetBackupBackupDiskBackupProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': location,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupId: pulumi.decodeInput(map['backupId'], pulumi.decodeString),
      backupVaultId: pulumi.decodeInput(
        map['backupVaultId'],
        pulumi.decodeString,
      ),
      computeInstanceBackupProperties: pulumi.decodeInput(
        map['computeInstanceBackupProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBackupBackupComputeInstanceBackupProperty.fromMap,
        ),
      ),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      dataSourceId: pulumi.decodeInput(
        map['dataSourceId'],
        pulumi.decodeString,
      ),
      diskBackupProperties: pulumi.decodeInput(
        map['diskBackupProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBackupBackupDiskBackupProperty.fromMap,
        ),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}

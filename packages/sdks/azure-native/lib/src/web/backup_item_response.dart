// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_backup_setting_response.dart';
import 'system_data_response.dart';

/// Backup description.
class const BackupItemResponse({
  /// Id of the backup.
  required final pulumi.Input<int> backupId,

  /// Name of the blob which contains data for this backup.
  required final pulumi.Input<String> blobName,

  /// Unique correlation identifier. Please use this along with the timestamp while communicating with Azure support.
  required final pulumi.Input<String> correlationId,

  /// Timestamp of the backup creation.
  required final pulumi.Input<String> created,

  /// List of databases included in the backup.
  required final pulumi.Input<List<DatabaseBackupSettingResponse>> databases,

  /// Timestamp when this backup finished.
  required final pulumi.Input<String> finishedTimeStamp,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  required final pulumi.Input<String> id,

  /// Kind of resource.
  final pulumi.Input<String?>? kind,

  /// Timestamp of a last restore operation which used this backup.
  required final pulumi.Input<String> lastRestoreTimeStamp,

  /// Details regarding this backup. Might contain an error message.
  required final pulumi.Input<String> log,

  /// The name of the resource
  required final pulumi.Input<String> name,

  /// True if this backup has been created due to a schedule being triggered.
  required final pulumi.Input<bool> scheduled,

  /// Size of the backup in bytes.
  required final pulumi.Input<double> sizeInBytes,

  /// Backup status.
  required final pulumi.Input<String> status,

  /// SAS URL for the storage account container which contains this backup.
  required final pulumi.Input<String> storageAccountUrl,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  required final pulumi.Input<SystemDataResponse> systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  required final pulumi.Input<String> type,

  /// Size of the original web app which has been backed up.
  required final pulumi.Input<double> websiteSizeInBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupId': backupId,
      'blobName': blobName,
      'correlationId': correlationId,
      'created': created,
      'databases':
          pulumi.Input.mapInputValue<
            List<DatabaseBackupSettingResponse>,
            List<Map<String, dynamic>>
          >(
            databases,
            (value) =>
                pulumi.Input.encodeList<
                  DatabaseBackupSettingResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'finishedTimeStamp': finishedTimeStamp,
      'id': id,
      'kind': ?kind,
      'lastRestoreTimeStamp': lastRestoreTimeStamp,
      'log': log,
      'name': name,
      'scheduled': scheduled,
      'sizeInBytes': sizeInBytes,
      'status': status,
      'storageAccountUrl': storageAccountUrl,
      'systemData':
          pulumi.Input.mapInputValue<SystemDataResponse, Map<String, dynamic>>(
            systemData,
            (value) => value.toMap(),
          ),
      'type': type,
      'websiteSizeInBytes': websiteSizeInBytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupId: pulumi.decodeInput(map['backupId'], pulumi.decodeInt),
      blobName: pulumi.decodeInput(map['blobName'], pulumi.decodeString),
      correlationId: pulumi.decodeInput(
        map['correlationId'],
        pulumi.decodeString,
      ),
      created: pulumi.decodeInput(map['created'], pulumi.decodeString),
      databases: pulumi.decodeInput(
        map['databases'],
        (value) => pulumi.decodeObjectList(
          value,
          DatabaseBackupSettingResponse.fromMap,
        ),
      ),
      finishedTimeStamp: pulumi.decodeInput(
        map['finishedTimeStamp'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      lastRestoreTimeStamp: pulumi.decodeInput(
        map['lastRestoreTimeStamp'],
        pulumi.decodeString,
      ),
      log: pulumi.decodeInput(map['log'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      scheduled: pulumi.decodeInput(map['scheduled'], pulumi.decodeBool),
      sizeInBytes: pulumi.decodeInput(map['sizeInBytes'], pulumi.decodeNumber),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      storageAccountUrl: pulumi.decodeInput(
        map['storageAccountUrl'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeObjectInput(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      websiteSizeInBytes: pulumi.decodeInput(
        map['websiteSizeInBytes'],
        pulumi.decodeNumber,
      ),
    );
  }
}

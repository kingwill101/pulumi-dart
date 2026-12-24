// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_backup_setting_response.dart';
import 'system_data_response.dart';

/// Result data returned by listWebAppBackupStatusSecretsSlot.
class const ListWebAppBackupStatusSecretsSlotResult({
  /// Id of the backup.
  final int? backupId,

  /// Name of the blob which contains data for this backup.
  final String? blobName,

  /// Unique correlation identifier. Please use this along with the timestamp while communicating with Azure support.
  final String? correlationId,

  /// Timestamp of the backup creation.
  final String? created,

  /// List of databases included in the backup.
  final List<DatabaseBackupSettingResponse>? databases,

  /// Timestamp when this backup finished.
  final String? finishedTimeStamp,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Kind of resource.
  final String? kind,

  /// Timestamp of a last restore operation which used this backup.
  final String? lastRestoreTimeStamp,

  /// Details regarding this backup. Might contain an error message.
  final String? log,

  /// The name of the resource
  final String? name,

  /// True if this backup has been created due to a schedule being triggered.
  final bool? scheduled,

  /// Size of the backup in bytes.
  final double? sizeInBytes,

  /// Backup status.
  final String? status,

  /// SAS URL for the storage account container which contains this backup.
  final String? storageAccountUrl,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Size of the original web app which has been backed up.
  final double? websiteSizeInBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupId': ?backupId,
      'blobName': ?blobName,
      'correlationId': ?correlationId,
      'created': ?created,
      'databases': ?switch (databases) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            DatabaseBackupSettingResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'finishedTimeStamp': ?finishedTimeStamp,
      'id': ?id,
      'kind': ?kind,
      'lastRestoreTimeStamp': ?lastRestoreTimeStamp,
      'log': ?log,
      'name': ?name,
      'scheduled': ?scheduled,
      'sizeInBytes': ?sizeInBytes,
      'status': ?status,
      'storageAccountUrl': ?storageAccountUrl,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'websiteSizeInBytes': ?websiteSizeInBytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupId: pulumi.decodeOptional(map['backupId'], pulumi.decodeInt),
      blobName: pulumi.decodeOptional(map['blobName'], pulumi.decodeString),
      correlationId: pulumi.decodeOptional(
        map['correlationId'],
        pulumi.decodeString,
      ),
      created: pulumi.decodeOptional(map['created'], pulumi.decodeString),
      databases: pulumi.decodeOptional(
        map['databases'],
        (value) => pulumi.decodeObjectList(
          value,
          DatabaseBackupSettingResponse.fromMap,
        ),
      ),
      finishedTimeStamp: pulumi.decodeOptional(
        map['finishedTimeStamp'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      lastRestoreTimeStamp: pulumi.decodeOptional(
        map['lastRestoreTimeStamp'],
        pulumi.decodeString,
      ),
      log: pulumi.decodeOptional(map['log'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      scheduled: pulumi.decodeOptional(map['scheduled'], pulumi.decodeBool),
      sizeInBytes: pulumi.decodeOptional(
        map['sizeInBytes'],
        pulumi.decodeNumber,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      storageAccountUrl: pulumi.decodeOptional(
        map['storageAccountUrl'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      websiteSizeInBytes: pulumi.decodeOptional(
        map['websiteSizeInBytes'],
        pulumi.decodeNumber,
      ),
    );
  }
}

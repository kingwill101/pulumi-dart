// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getBackup.
class GetBackupResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// UUID v4 used to identify the Backup
  final String? backupId;

  /// ResourceId used to identify the backup policy
  final String? backupPolicyResourceId;

  /// Type of backup Manual or Scheduled
  final String? backupType;

  /// The creation date of the backup
  final String? creationDate;

  /// Failure reason
  final String? failureReason;

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id;

  /// Label for backup
  final String? label;

  /// The name of the resource
  final String? name;

  /// Azure lifecycle management
  final String? provisioningState;

  /// Size of backup in bytes
  final double? size;

  /// The name of the snapshot
  final String? snapshotName;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Manual backup an already existing snapshot. This will always be false for scheduled backups and true/false for manual backups
  final bool? useExistingSnapshot;

  /// ResourceId used to identify the Volume
  final String? volumeResourceId;

  /// Creates a new [GetBackupResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [backupId] UUID v4 used to identify the Backup
  /// [backupPolicyResourceId] ResourceId used to identify the backup policy
  /// [backupType] Type of backup Manual or Scheduled
  /// [creationDate] The creation date of the backup
  /// [failureReason] Failure reason
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [label] Label for backup
  /// [name] The name of the resource
  /// [provisioningState] Azure lifecycle management
  /// [size] Size of backup in bytes
  /// [snapshotName] The name of the snapshot
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  /// [useExistingSnapshot] Manual backup an already existing snapshot. This will always be false for scheduled backups and true/false for manual backups
  /// [volumeResourceId] ResourceId used to identify the Volume
  new({
    this.azureApiVersion,
    this.backupId,
    this.backupPolicyResourceId,
    this.backupType,
    this.creationDate,
    this.failureReason,
    this.id,
    this.label,
    this.name,
    this.provisioningState,
    this.size,
    this.snapshotName,
    this.systemData,
    this.type,
    bool? useExistingSnapshot,
    this.volumeResourceId,
  }) : useExistingSnapshot = useExistingSnapshot ?? false;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'backupId': ?backupId,
      'backupPolicyResourceId': ?backupPolicyResourceId,
      'backupType': ?backupType,
      'creationDate': ?creationDate,
      'failureReason': ?failureReason,
      'id': ?id,
      'label': ?label,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'size': ?size,
      'snapshotName': ?snapshotName,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'useExistingSnapshot': ?useExistingSnapshot,
      'volumeResourceId': ?volumeResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      backupId: pulumi.decodeOptional(map['backupId'], pulumi.decodeString),
      backupPolicyResourceId: pulumi.decodeOptional(
        map['backupPolicyResourceId'],
        pulumi.decodeString,
      ),
      backupType: pulumi.decodeOptional(map['backupType'], pulumi.decodeString),
      creationDate: pulumi.decodeOptional(
        map['creationDate'],
        pulumi.decodeString,
      ),
      failureReason: pulumi.decodeOptional(
        map['failureReason'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      label: pulumi.decodeOptional(map['label'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      size: pulumi.decodeOptional(map['size'], pulumi.decodeNumber),
      snapshotName: pulumi.decodeOptional(
        map['snapshotName'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      useExistingSnapshot: pulumi.decodeOptional(
        map['useExistingSnapshot'],
        pulumi.decodeBool,
      ),
      volumeResourceId: pulumi.decodeOptional(
        map['volumeResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}

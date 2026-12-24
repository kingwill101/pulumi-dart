// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A2A protected disk details.
class const A2AProtectedDiskDetailsResponse({
  /// The disk level operations list.
  final pulumi.Input<List<String>?>? allowedDiskLevelOperation,

  /// The data pending at source virtual machine in MB.
  final pulumi.Input<double?>? dataPendingAtSourceAgentInMB,

  /// The data pending for replication in MB at staging account.
  final pulumi.Input<double?>? dataPendingInStagingStorageAccountInMB,

  /// The KeyVault resource id for secret (BEK).
  final pulumi.Input<String?>? dekKeyVaultArmId,

  /// The disk capacity in bytes.
  final pulumi.Input<double?>? diskCapacityInBytes,

  /// The disk name.
  final pulumi.Input<String?>? diskName,

  /// The disk state.
  final pulumi.Input<String?>? diskState,

  /// The type of disk.
  final pulumi.Input<String?>? diskType,

  /// The disk uri.
  final pulumi.Input<String?>? diskUri,

  /// The failover name for the managed disk.
  final pulumi.Input<String?>? failoverDiskName,

  /// A value indicating whether vm has encrypted os disk or not.
  final pulumi.Input<bool?>? isDiskEncrypted,

  /// A value indicating whether disk key got encrypted or not.
  final pulumi.Input<bool?>? isDiskKeyEncrypted,

  /// The KeyVault resource id for key (KEK).
  final pulumi.Input<String?>? kekKeyVaultArmId,

  /// The key URL / identifier (KEK).
  final pulumi.Input<String?>? keyIdentifier,

  /// The type of the monitoring job. The progress is contained in MonitoringPercentageCompletion property.
  final pulumi.Input<String?>? monitoringJobType,

  /// The percentage of the monitoring job. The type of the monitoring job is defined by MonitoringJobType property.
  final pulumi.Input<int?>? monitoringPercentageCompletion,

  /// The primary disk storage account.
  final pulumi.Input<String?>? primaryDiskAzureStorageAccountId,

  /// The primary staging storage account.
  final pulumi.Input<String?>? primaryStagingAzureStorageAccountId,

  /// The recovery disk storage account.
  final pulumi.Input<String?>? recoveryAzureStorageAccountId,

  /// Recovery disk uri.
  final pulumi.Input<String?>? recoveryDiskUri,

  /// A value indicating whether resync is required for this disk.
  final pulumi.Input<bool?>? resyncRequired,

  /// The secret URL / identifier (BEK).
  final pulumi.Input<String?>? secretIdentifier,

  /// The test failover name for the managed disk.
  final pulumi.Input<String?>? tfoDiskName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedDiskLevelOperation': ?allowedDiskLevelOperation,
      'dataPendingAtSourceAgentInMB': ?dataPendingAtSourceAgentInMB,
      'dataPendingInStagingStorageAccountInMB':
          ?dataPendingInStagingStorageAccountInMB,
      'dekKeyVaultArmId': ?dekKeyVaultArmId,
      'diskCapacityInBytes': ?diskCapacityInBytes,
      'diskName': ?diskName,
      'diskState': ?diskState,
      'diskType': ?diskType,
      'diskUri': ?diskUri,
      'failoverDiskName': ?failoverDiskName,
      'isDiskEncrypted': ?isDiskEncrypted,
      'isDiskKeyEncrypted': ?isDiskKeyEncrypted,
      'kekKeyVaultArmId': ?kekKeyVaultArmId,
      'keyIdentifier': ?keyIdentifier,
      'monitoringJobType': ?monitoringJobType,
      'monitoringPercentageCompletion': ?monitoringPercentageCompletion,
      'primaryDiskAzureStorageAccountId': ?primaryDiskAzureStorageAccountId,
      'primaryStagingAzureStorageAccountId':
          ?primaryStagingAzureStorageAccountId,
      'recoveryAzureStorageAccountId': ?recoveryAzureStorageAccountId,
      'recoveryDiskUri': ?recoveryDiskUri,
      'resyncRequired': ?resyncRequired,
      'secretIdentifier': ?secretIdentifier,
      'tfoDiskName': ?tfoDiskName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedDiskLevelOperation: pulumi.decodeOptionalInput(
        map['allowedDiskLevelOperation'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dataPendingAtSourceAgentInMB: pulumi.decodeOptionalInput(
        map['dataPendingAtSourceAgentInMB'],
        pulumi.decodeNumber,
      ),
      dataPendingInStagingStorageAccountInMB: pulumi.decodeOptionalInput(
        map['dataPendingInStagingStorageAccountInMB'],
        pulumi.decodeNumber,
      ),
      dekKeyVaultArmId: pulumi.decodeOptionalInput(
        map['dekKeyVaultArmId'],
        pulumi.decodeString,
      ),
      diskCapacityInBytes: pulumi.decodeOptionalInput(
        map['diskCapacityInBytes'],
        pulumi.decodeNumber,
      ),
      diskName: pulumi.decodeOptionalInput(
        map['diskName'],
        pulumi.decodeString,
      ),
      diskState: pulumi.decodeOptionalInput(
        map['diskState'],
        pulumi.decodeString,
      ),
      diskType: pulumi.decodeOptionalInput(
        map['diskType'],
        pulumi.decodeString,
      ),
      diskUri: pulumi.decodeOptionalInput(map['diskUri'], pulumi.decodeString),
      failoverDiskName: pulumi.decodeOptionalInput(
        map['failoverDiskName'],
        pulumi.decodeString,
      ),
      isDiskEncrypted: pulumi.decodeOptionalInput(
        map['isDiskEncrypted'],
        pulumi.decodeBool,
      ),
      isDiskKeyEncrypted: pulumi.decodeOptionalInput(
        map['isDiskKeyEncrypted'],
        pulumi.decodeBool,
      ),
      kekKeyVaultArmId: pulumi.decodeOptionalInput(
        map['kekKeyVaultArmId'],
        pulumi.decodeString,
      ),
      keyIdentifier: pulumi.decodeOptionalInput(
        map['keyIdentifier'],
        pulumi.decodeString,
      ),
      monitoringJobType: pulumi.decodeOptionalInput(
        map['monitoringJobType'],
        pulumi.decodeString,
      ),
      monitoringPercentageCompletion: pulumi.decodeOptionalInput(
        map['monitoringPercentageCompletion'],
        pulumi.decodeInt,
      ),
      primaryDiskAzureStorageAccountId: pulumi.decodeOptionalInput(
        map['primaryDiskAzureStorageAccountId'],
        pulumi.decodeString,
      ),
      primaryStagingAzureStorageAccountId: pulumi.decodeOptionalInput(
        map['primaryStagingAzureStorageAccountId'],
        pulumi.decodeString,
      ),
      recoveryAzureStorageAccountId: pulumi.decodeOptionalInput(
        map['recoveryAzureStorageAccountId'],
        pulumi.decodeString,
      ),
      recoveryDiskUri: pulumi.decodeOptionalInput(
        map['recoveryDiskUri'],
        pulumi.decodeString,
      ),
      resyncRequired: pulumi.decodeOptionalInput(
        map['resyncRequired'],
        pulumi.decodeBool,
      ),
      secretIdentifier: pulumi.decodeOptionalInput(
        map['secretIdentifier'],
        pulumi.decodeString,
      ),
      tfoDiskName: pulumi.decodeOptionalInput(
        map['tfoDiskName'],
        pulumi.decodeString,
      ),
    );
  }
}

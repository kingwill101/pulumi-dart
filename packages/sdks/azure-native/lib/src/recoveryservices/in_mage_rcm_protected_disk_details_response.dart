// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'in_mage_rcm_sync_details_response.dart';

/// InMageRcm protected disk details.
class const InMageRcmProtectedDiskDetailsResponse({
  /// The disk capacity in bytes.
  required final pulumi.Input<double> capacityInBytes,

  /// The custom target Azure disk name.
  final pulumi.Input<String?>? customTargetDiskName,

  /// The data pending at source agent in MB.
  required final pulumi.Input<double> dataPendingAtSourceAgentInMB,

  /// The data pending in log data store in MB.
  required final pulumi.Input<double> dataPendingInLogDataStoreInMB,

  /// The DiskEncryptionSet ARM Id.
  required final pulumi.Input<String> diskEncryptionSetId,

  /// The disk Id.
  required final pulumi.Input<String> diskId,

  /// The disk name.
  required final pulumi.Input<String> diskName,

  /// The disk state.
  required final pulumi.Input<String> diskState,

  /// The disk type.
  final pulumi.Input<String?>? diskType,

  /// The initial replication details.
  final pulumi.Input<InMageRcmSyncDetailsResponse?>? irDetails,

  /// A value indicating whether initial replication is complete or not.
  required final pulumi.Input<String> isInitialReplicationComplete,

  /// A value indicating whether the disk is the OS disk.
  required final pulumi.Input<String> isOSDisk,

  /// The log storage account ARM Id.
  required final pulumi.Input<String> logStorageAccountId,

  /// The resync details.
  final pulumi.Input<InMageRcmSyncDetailsResponse?>? resyncDetails,

  /// The logical sector size (in bytes), 512 by default.
  final pulumi.Input<int?>? sectorSizeInBytes,

  /// The uri of the seed blob.
  required final pulumi.Input<String> seedBlobUri,

  /// The ARM Id of the seed managed disk.
  required final pulumi.Input<String> seedManagedDiskId,

  /// The ARM Id of the target managed disk.
  required final pulumi.Input<String> targetManagedDiskId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityInBytes': capacityInBytes,
      'customTargetDiskName': ?customTargetDiskName,
      'dataPendingAtSourceAgentInMB': dataPendingAtSourceAgentInMB,
      'dataPendingInLogDataStoreInMB': dataPendingInLogDataStoreInMB,
      'diskEncryptionSetId': diskEncryptionSetId,
      'diskId': diskId,
      'diskName': diskName,
      'diskState': diskState,
      'diskType': ?diskType,
      'irDetails':
          ?pulumi.Input.mapOptionalInputValue<
            InMageRcmSyncDetailsResponse,
            Map<String, dynamic>
          >(irDetails, (value) => value.toMap()),
      'isInitialReplicationComplete': isInitialReplicationComplete,
      'isOSDisk': isOSDisk,
      'logStorageAccountId': logStorageAccountId,
      'resyncDetails':
          ?pulumi.Input.mapOptionalInputValue<
            InMageRcmSyncDetailsResponse,
            Map<String, dynamic>
          >(resyncDetails, (value) => value.toMap()),
      'sectorSizeInBytes': ?sectorSizeInBytes,
      'seedBlobUri': seedBlobUri,
      'seedManagedDiskId': seedManagedDiskId,
      'targetManagedDiskId': targetManagedDiskId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityInBytes: pulumi.decodeInput(
        map['capacityInBytes'],
        pulumi.decodeNumber,
      ),
      customTargetDiskName: pulumi.decodeOptionalInput(
        map['customTargetDiskName'],
        pulumi.decodeString,
      ),
      dataPendingAtSourceAgentInMB: pulumi.decodeInput(
        map['dataPendingAtSourceAgentInMB'],
        pulumi.decodeNumber,
      ),
      dataPendingInLogDataStoreInMB: pulumi.decodeInput(
        map['dataPendingInLogDataStoreInMB'],
        pulumi.decodeNumber,
      ),
      diskEncryptionSetId: pulumi.decodeInput(
        map['diskEncryptionSetId'],
        pulumi.decodeString,
      ),
      diskId: pulumi.decodeInput(map['diskId'], pulumi.decodeString),
      diskName: pulumi.decodeInput(map['diskName'], pulumi.decodeString),
      diskState: pulumi.decodeInput(map['diskState'], pulumi.decodeString),
      diskType: pulumi.decodeOptionalInput(
        map['diskType'],
        pulumi.decodeString,
      ),
      irDetails: pulumi.decodeOptionalObjectInput(
        map['irDetails'],
        InMageRcmSyncDetailsResponse.fromMap,
      ),
      isInitialReplicationComplete: pulumi.decodeInput(
        map['isInitialReplicationComplete'],
        pulumi.decodeString,
      ),
      isOSDisk: pulumi.decodeInput(map['isOSDisk'], pulumi.decodeString),
      logStorageAccountId: pulumi.decodeInput(
        map['logStorageAccountId'],
        pulumi.decodeString,
      ),
      resyncDetails: pulumi.decodeOptionalObjectInput(
        map['resyncDetails'],
        InMageRcmSyncDetailsResponse.fromMap,
      ),
      sectorSizeInBytes: pulumi.decodeOptionalInput(
        map['sectorSizeInBytes'],
        pulumi.decodeInt,
      ),
      seedBlobUri: pulumi.decodeInput(map['seedBlobUri'], pulumi.decodeString),
      seedManagedDiskId: pulumi.decodeInput(
        map['seedManagedDiskId'],
        pulumi.decodeString,
      ),
      targetManagedDiskId: pulumi.decodeInput(
        map['targetManagedDiskId'],
        pulumi.decodeString,
      ),
    );
  }
}

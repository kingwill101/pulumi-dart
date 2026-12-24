// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'in_mage_rcm_failback_sync_details_response.dart';

/// InMageRcmFailback protected disk details.
class const InMageRcmFailbackProtectedDiskDetailsResponse({
  /// The disk capacity in bytes.
  required final pulumi.Input<double> capacityInBytes,

  /// The data pending at source agent in MB.
  required final pulumi.Input<double> dataPendingAtSourceAgentInMB,

  /// The data pending in log data store in MB.
  required final pulumi.Input<double> dataPendingInLogDataStoreInMB,

  /// The disk Id (reported by source agent).
  required final pulumi.Input<String> diskId,

  /// The disk name.
  required final pulumi.Input<String> diskName,

  /// The disk Uuid (reported by vCenter).
  required final pulumi.Input<String> diskUuid,

  /// The initial replication details.
  final pulumi.Input<InMageRcmFailbackSyncDetailsResponse?>? irDetails,

  /// A value indicating whether initial replication is complete or not.
  required final pulumi.Input<String> isInitialReplicationComplete,

  /// A value indicating whether the disk is the OS disk.
  required final pulumi.Input<String> isOSDisk,

  /// The last sync time.
  required final pulumi.Input<String> lastSyncTime,

  /// The resync details.
  final pulumi.Input<InMageRcmFailbackSyncDetailsResponse?>? resyncDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityInBytes': capacityInBytes,
      'dataPendingAtSourceAgentInMB': dataPendingAtSourceAgentInMB,
      'dataPendingInLogDataStoreInMB': dataPendingInLogDataStoreInMB,
      'diskId': diskId,
      'diskName': diskName,
      'diskUuid': diskUuid,
      'irDetails':
          ?pulumi.Input.mapOptionalInputValue<
            InMageRcmFailbackSyncDetailsResponse,
            Map<String, dynamic>
          >(irDetails, (value) => value.toMap()),
      'isInitialReplicationComplete': isInitialReplicationComplete,
      'isOSDisk': isOSDisk,
      'lastSyncTime': lastSyncTime,
      'resyncDetails':
          ?pulumi.Input.mapOptionalInputValue<
            InMageRcmFailbackSyncDetailsResponse,
            Map<String, dynamic>
          >(resyncDetails, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityInBytes: pulumi.decodeInput(
        map['capacityInBytes'],
        pulumi.decodeNumber,
      ),
      dataPendingAtSourceAgentInMB: pulumi.decodeInput(
        map['dataPendingAtSourceAgentInMB'],
        pulumi.decodeNumber,
      ),
      dataPendingInLogDataStoreInMB: pulumi.decodeInput(
        map['dataPendingInLogDataStoreInMB'],
        pulumi.decodeNumber,
      ),
      diskId: pulumi.decodeInput(map['diskId'], pulumi.decodeString),
      diskName: pulumi.decodeInput(map['diskName'], pulumi.decodeString),
      diskUuid: pulumi.decodeInput(map['diskUuid'], pulumi.decodeString),
      irDetails: pulumi.decodeOptionalObjectInput(
        map['irDetails'],
        InMageRcmFailbackSyncDetailsResponse.fromMap,
      ),
      isInitialReplicationComplete: pulumi.decodeInput(
        map['isInitialReplicationComplete'],
        pulumi.decodeString,
      ),
      isOSDisk: pulumi.decodeInput(map['isOSDisk'], pulumi.decodeString),
      lastSyncTime: pulumi.decodeInput(
        map['lastSyncTime'],
        pulumi.decodeString,
      ),
      resyncDetails: pulumi.decodeOptionalObjectInput(
        map['resyncDetails'],
        InMageRcmFailbackSyncDetailsResponse.fromMap,
      ),
    );
  }
}

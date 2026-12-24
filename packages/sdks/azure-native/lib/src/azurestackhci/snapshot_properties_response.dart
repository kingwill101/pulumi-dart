// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'creation_data_response.dart';
import 'snapshot_status_response.dart';

/// Properties under the snapshot resource
class const SnapshotPropertiesResponse({
  /// Data used when creating a snapshot
  final pulumi.Input<CreationDataResponse?>? creationData,

  /// The size of the disk in bytes.
  required final pulumi.Input<double> diskSizeBytes,

  /// Provisioning state of the snapshot.
  required final pulumi.Input<String> provisioningState,

  /// The observed state of snapshots
  required final pulumi.Input<SnapshotStatusResponse> status,

  /// The time when the snapshot was created.
  required final pulumi.Input<String> timeCreated,

  /// Unique identifier for the snapshot.
  required final pulumi.Input<String> uniqueId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationData':
          ?pulumi.Input.mapOptionalInputValue<
            CreationDataResponse,
            Map<String, dynamic>
          >(creationData, (value) => value.toMap()),
      'diskSizeBytes': diskSizeBytes,
      'provisioningState': provisioningState,
      'status':
          pulumi.Input.mapInputValue<
            SnapshotStatusResponse,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
      'timeCreated': timeCreated,
      'uniqueId': uniqueId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationData: pulumi.decodeOptionalObjectInput(
        map['creationData'],
        CreationDataResponse.fromMap,
      ),
      diskSizeBytes: pulumi.decodeInput(
        map['diskSizeBytes'],
        pulumi.decodeNumber,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeObjectInput(
        map['status'],
        SnapshotStatusResponse.fromMap,
      ),
      timeCreated: pulumi.decodeInput(map['timeCreated'], pulumi.decodeString),
      uniqueId: pulumi.decodeInput(map['uniqueId'], pulumi.decodeString),
    );
  }
}

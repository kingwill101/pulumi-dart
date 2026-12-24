// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'remote_path_response.dart';

/// Replication properties
class const ReplicationObjectResponse({
  /// Indicates whether the local volume is the source or destination for the Volume Replication
  final pulumi.Input<String?>? endpointType,

  /// The full path to a volume that is to be migrated into ANF. Required for Migration volumes
  final pulumi.Input<RemotePathResponse?>? remotePath,

  /// The remote region for the other end of the Volume Replication.
  final pulumi.Input<String?>? remoteVolumeRegion,

  /// The resource ID of the remote volume. Required for cross region and cross zone replication
  final pulumi.Input<String?>? remoteVolumeResourceId,

  /// Id
  required final pulumi.Input<String> replicationId,

  /// Schedule
  final pulumi.Input<String?>? replicationSchedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointType': ?endpointType,
      'remotePath':
          ?pulumi.Input.mapOptionalInputValue<
            RemotePathResponse,
            Map<String, dynamic>
          >(remotePath, (value) => value.toMap()),
      'remoteVolumeRegion': ?remoteVolumeRegion,
      'remoteVolumeResourceId': ?remoteVolumeResourceId,
      'replicationId': replicationId,
      'replicationSchedule': ?replicationSchedule,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointType: pulumi.decodeOptionalInput(
        map['endpointType'],
        pulumi.decodeString,
      ),
      remotePath: pulumi.decodeOptionalObjectInput(
        map['remotePath'],
        RemotePathResponse.fromMap,
      ),
      remoteVolumeRegion: pulumi.decodeOptionalInput(
        map['remoteVolumeRegion'],
        pulumi.decodeString,
      ),
      remoteVolumeResourceId: pulumi.decodeOptionalInput(
        map['remoteVolumeResourceId'],
        pulumi.decodeString,
      ),
      replicationId: pulumi.decodeInput(
        map['replicationId'],
        pulumi.decodeString,
      ),
      replicationSchedule: pulumi.decodeOptionalInput(
        map['replicationSchedule'],
        pulumi.decodeString,
      ),
    );
  }
}

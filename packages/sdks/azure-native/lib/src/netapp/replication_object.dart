// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'remote_path.dart';

/// Replication properties
class const ReplicationObject({
  /// Indicates whether the local volume is the source or destination for the Volume Replication
  final pulumi.Input<dynamic>? endpointType,

  /// The full path to a volume that is to be migrated into ANF. Required for Migration volumes
  final pulumi.Input<RemotePath?>? remotePath,

  /// The remote region for the other end of the Volume Replication.
  final pulumi.Input<String?>? remoteVolumeRegion,

  /// The resource ID of the remote volume. Required for cross region and cross zone replication
  final pulumi.Input<String?>? remoteVolumeResourceId,

  /// Schedule
  final pulumi.Input<dynamic>? replicationSchedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointType': ?endpointType,
      'remotePath':
          ?pulumi.Input.mapOptionalInputValue<RemotePath, Map<String, dynamic>>(
            remotePath,
            (value) => value.toMap(),
          ),
      'remoteVolumeRegion': ?remoteVolumeRegion,
      'remoteVolumeResourceId': ?remoteVolumeResourceId,
      'replicationSchedule': ?replicationSchedule,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpointType: pulumi.decodeOptionalInput(
        map['endpointType'],
        (value) => value,
      ),
      remotePath: pulumi.decodeOptionalObjectInput(
        map['remotePath'],
        RemotePath.fromMap,
      ),
      remoteVolumeRegion: pulumi.decodeOptionalInput(
        map['remoteVolumeRegion'],
        pulumi.decodeString,
      ),
      remoteVolumeResourceId: pulumi.decodeOptionalInput(
        map['remoteVolumeResourceId'],
        pulumi.decodeString,
      ),
      replicationSchedule: pulumi.decodeOptionalInput(
        map['replicationSchedule'],
        (value) => value,
      ),
    );
  }
}

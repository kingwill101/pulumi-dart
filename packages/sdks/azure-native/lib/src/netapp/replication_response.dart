// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Replication properties
class const ReplicationResponse({
  /// Indicates whether the local volume is the source or destination for the Volume Replication
  final pulumi.Input<String?>? endpointType,

  /// The remote region for the other end of the Volume Replication.
  final pulumi.Input<String?>? remoteVolumeRegion,

  /// The resource ID of the remote volume.
  required final pulumi.Input<String> remoteVolumeResourceId,

  /// UUID v4 used to identify the replication.
  required final pulumi.Input<String> replicationId,

  /// Schedule
  final pulumi.Input<String?>? replicationSchedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpointType': ?endpointType,
      'remoteVolumeRegion': ?remoteVolumeRegion,
      'remoteVolumeResourceId': remoteVolumeResourceId,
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
      remoteVolumeRegion: pulumi.decodeOptionalInput(
        map['remoteVolumeRegion'],
        pulumi.decodeString,
      ),
      remoteVolumeResourceId: pulumi.decodeInput(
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

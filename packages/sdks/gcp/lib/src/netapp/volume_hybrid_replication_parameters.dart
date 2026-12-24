// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VolumeHybridReplicationParameters({
  /// Optional. Name of source cluster location associated with the replication. This is a free-form field
  /// for display purposes only.
  final pulumi.Input<String?>? clusterLocation,

  /// Optional. Description of the replication.
  final pulumi.Input<String?>? description,

  /// Optional. Type of the hybrid replication. Use `MIGRATION` to create a volume migration
  /// and `ONPREM_REPLICATION` to create an external replication.
  /// Other values are read-only. `REVERSE_ONPREM_REPLICATION` is used to represent an external
  /// replication which got reversed. Default is `MIGRATION`.
  /// Possible values are: `MIGRATION`, `CONTINUOUS_REPLICATION`, `ONPREM_REPLICATION`, `REVERSE_ONPREM_REPLICATION`.
  final pulumi.Input<String?>? hybridReplicationType,

  /// Optional. Labels to be added to the replication as the key value pairs.
  /// An object containing a list of "key": value pairs. Example: { "name": "wrench", "mass": "1.3kg", "count": "3" }.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Optional. If the source is a FlexGroup volume, this field needs to match the number of constituents in the FlexGroup.
  final pulumi.Input<int?>? largeVolumeConstituentCount,

  /// Required. Name of the ONTAP source cluster to be peered with NetApp Volumes.
  final pulumi.Input<String?>? peerClusterName,

  /// Required. List of all intercluster LIF IP addresses of the ONTAP source cluster.
  final pulumi.Input<List<String>?>? peerIpAddresses,

  /// Required. Name of the ONTAP source vserver SVM to be peered with NetApp Volumes.
  final pulumi.Input<String?>? peerSvmName,

  /// Required. Name of the ONTAP source volume to be replicated to NetApp Volumes destination volume.
  final pulumi.Input<String?>? peerVolumeName,

  /// Required. Desired name for the replication of this volume.
  final pulumi.Input<String?>? replication,

  /// Optional. Replication Schedule for the replication created.
  /// Possible values are: `EVERY_10_MINUTES`, `HOURLY`, `DAILY`.
  final pulumi.Input<String?>? replicationSchedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterLocation': ?clusterLocation,
      'description': ?description,
      'hybridReplicationType': ?hybridReplicationType,
      'labels': ?labels,
      'largeVolumeConstituentCount': ?largeVolumeConstituentCount,
      'peerClusterName': ?peerClusterName,
      'peerIpAddresses': ?peerIpAddresses,
      'peerSvmName': ?peerSvmName,
      'peerVolumeName': ?peerVolumeName,
      'replication': ?replication,
      'replicationSchedule': ?replicationSchedule,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterLocation: pulumi.decodeOptionalInput(
        map['clusterLocation'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      hybridReplicationType: pulumi.decodeOptionalInput(
        map['hybridReplicationType'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      largeVolumeConstituentCount: pulumi.decodeOptionalInput(
        map['largeVolumeConstituentCount'],
        pulumi.decodeInt,
      ),
      peerClusterName: pulumi.decodeOptionalInput(
        map['peerClusterName'],
        pulumi.decodeString,
      ),
      peerIpAddresses: pulumi.decodeOptionalInput(
        map['peerIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      peerSvmName: pulumi.decodeOptionalInput(
        map['peerSvmName'],
        pulumi.decodeString,
      ),
      peerVolumeName: pulumi.decodeOptionalInput(
        map['peerVolumeName'],
        pulumi.decodeString,
      ),
      replication: pulumi.decodeOptionalInput(
        map['replication'],
        pulumi.decodeString,
      ),
      replicationSchedule: pulumi.decodeOptionalInput(
        map['replicationSchedule'],
        pulumi.decodeString,
      ),
    );
  }
}

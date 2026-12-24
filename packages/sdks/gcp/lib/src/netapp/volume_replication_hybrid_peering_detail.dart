// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VolumeReplicationHybridPeeringDetail({
  /// (Output)
  /// Optional. Copy-paste-able commands to be used on user's ONTAP to accept peering requests.
  final pulumi.Input<String?>? command,

  /// (Output)
  /// Optional. Expiration time for the peering command to be executed on user's ONTAP.
  /// Uses RFC 3339, where generated output will always be Z-normalized and uses 0, 3, 6 or 9 fractional digits. Offsets other than "Z" are also accepted.
  final pulumi.Input<String?>? commandExpiryTime,

  /// (Output)
  /// Optional. Temporary passphrase generated to accept cluster peering command.
  final pulumi.Input<String?>? passphrase,

  /// (Output)
  /// Optional. Name of the user's local source cluster to be peered with the destination cluster.
  final pulumi.Input<String?>? peerClusterName,

  /// (Output)
  /// Optional. Name of the user's local source vserver svm to be peered with the destination vserver svm.
  final pulumi.Input<String?>? peerSvmName,

  /// (Output)
  /// Optional. Name of the user's local source volume to be peered with the destination volume.
  final pulumi.Input<String?>? peerVolumeName,

  /// (Output)
  /// Optional. IP address of the subnet.
  final pulumi.Input<String?>? subnetIp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'command': ?command,
      'commandExpiryTime': ?commandExpiryTime,
      'passphrase': ?passphrase,
      'peerClusterName': ?peerClusterName,
      'peerSvmName': ?peerSvmName,
      'peerVolumeName': ?peerVolumeName,
      'subnetIp': ?subnetIp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      command: pulumi.decodeOptionalInput(map['command'], pulumi.decodeString),
      commandExpiryTime: pulumi.decodeOptionalInput(
        map['commandExpiryTime'],
        pulumi.decodeString,
      ),
      passphrase: pulumi.decodeOptionalInput(
        map['passphrase'],
        pulumi.decodeString,
      ),
      peerClusterName: pulumi.decodeOptionalInput(
        map['peerClusterName'],
        pulumi.decodeString,
      ),
      peerSvmName: pulumi.decodeOptionalInput(
        map['peerSvmName'],
        pulumi.decodeString,
      ),
      peerVolumeName: pulumi.decodeOptionalInput(
        map['peerVolumeName'],
        pulumi.decodeString,
      ),
      subnetIp: pulumi.decodeOptionalInput(
        map['subnetIp'],
        pulumi.decodeString,
      ),
    );
  }
}

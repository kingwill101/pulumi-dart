// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Extended location of the resource.
class const RegisteredClusterNodesResponse({
  /// The BIOS ID.
  final pulumi.Input<String?>? biosId,

  /// The cluster node name.
  final pulumi.Input<String?>? clusterNodeFqdn,

  /// A value indicating whether this represents virtual entity hosting all the shared disks.
  final pulumi.Input<bool?>? isSharedDiskVirtualNode,

  /// The machine ID.
  final pulumi.Input<String?>? machineId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'biosId': ?biosId,
      'clusterNodeFqdn': ?clusterNodeFqdn,
      'isSharedDiskVirtualNode': ?isSharedDiskVirtualNode,
      'machineId': ?machineId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      biosId: pulumi.decodeOptionalInput(map['biosId'], pulumi.decodeString),
      clusterNodeFqdn: pulumi.decodeOptionalInput(
        map['clusterNodeFqdn'],
        pulumi.decodeString,
      ),
      isSharedDiskVirtualNode: pulumi.decodeOptionalInput(
        map['isSharedDiskVirtualNode'],
        pulumi.decodeBool,
      ),
      machineId: pulumi.decodeOptionalInput(
        map['machineId'],
        pulumi.decodeString,
      ),
    );
  }
}

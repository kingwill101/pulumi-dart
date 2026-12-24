// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterClusterNode({
  /// Whether the node is a leader node or a compute node
  final pulumi.Input<String?>? nodeRole,

  /// The private IP address of a node within a cluster
  final pulumi.Input<String?>? privateIpAddress,

  /// The public IP address of a node within a cluster
  final pulumi.Input<String?>? publicIpAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodeRole': ?nodeRole,
      'privateIpAddress': ?privateIpAddress,
      'publicIpAddress': ?publicIpAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeRole: pulumi.decodeOptionalInput(
        map['nodeRole'],
        pulumi.decodeString,
      ),
      privateIpAddress: pulumi.decodeOptionalInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      publicIpAddress: pulumi.decodeOptionalInput(
        map['publicIpAddress'],
        pulumi.decodeString,
      ),
    );
  }
}

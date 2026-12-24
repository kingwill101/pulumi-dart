// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterClusterNode({
  /// Whether the node is a leader node or a compute node
  required final pulumi.Input<String> nodeRole,

  /// Private IP address of a node within a cluster
  required final pulumi.Input<String> privateIpAddress,

  /// Public IP address of a node within a cluster
  required final pulumi.Input<String> publicIpAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodeRole': nodeRole,
      'privateIpAddress': privateIpAddress,
      'publicIpAddress': publicIpAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeRole: pulumi.decodeInput(map['nodeRole'], pulumi.decodeString),
      privateIpAddress: pulumi.decodeInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
      publicIpAddress: pulumi.decodeInput(
        map['publicIpAddress'],
        pulumi.decodeString,
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NodeGroupRemoteAccess({
  /// EC2 Key Pair name that provides access for remote communication with the worker nodes in the EKS Node Group. If you specify this configuration, but do not specify `sourceSecurityGroupIds` when you create an EKS Node Group, either port 3389 for Windows, or port 22 for all other operating systems is opened on the worker nodes to the Internet (0.0.0.0/0). For Windows nodes, this will allow you to use RDP, for all others this allows you to SSH into the worker nodes.
  final pulumi.Input<String?>? ec2SshKey,

  /// Set of EC2 Security Group IDs to allow SSH access (port 22) from on the worker nodes. If you specify `ec2SshKey`, but do not specify this configuration when you create an EKS Node Group, port 22 on the worker nodes is opened to the Internet (0.0.0.0/0).
  final pulumi.Input<List<String>?>? sourceSecurityGroupIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ec2SshKey': ?ec2SshKey,
      'sourceSecurityGroupIds': ?sourceSecurityGroupIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ec2SshKey: pulumi.decodeOptionalInput(
        map['ec2SshKey'],
        pulumi.decodeString,
      ),
      sourceSecurityGroupIds: pulumi.decodeOptionalInput(
        map['sourceSecurityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNodeGroupRemoteAccess({
  /// EC2 Key Pair name that provides access for SSH communication with the worker nodes in the EKS Node Group.
  required final pulumi.Input<String> ec2SshKey,

  /// Set of EC2 Security Group IDs to allow SSH access (port 22) from on the worker nodes.
  required final pulumi.Input<List<String>> sourceSecurityGroupIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ec2SshKey': ec2SshKey,
      'sourceSecurityGroupIds': sourceSecurityGroupIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ec2SshKey: pulumi.decodeInput(map['ec2SshKey'], pulumi.decodeString),
      sourceSecurityGroupIds: pulumi.decodeInput(
        map['sourceSecurityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

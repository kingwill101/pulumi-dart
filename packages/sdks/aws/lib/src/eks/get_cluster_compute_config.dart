// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterComputeConfig({
  /// Whether zonal shift is enabled.
  required final pulumi.Input<bool> enabled,

  /// List of node pools for the EKS Auto Mode compute capability.
  required final pulumi.Input<List<String>> nodePools,

  /// The ARN of the IAM Role EKS will assign to EC2 Managed Instances in your EKS Auto Mode cluster.
  required final pulumi.Input<String> nodeRoleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'nodePools': nodePools,
      'nodeRoleArn': nodeRoleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      nodePools: pulumi.decodeInput(
        map['nodePools'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      nodeRoleArn: pulumi.decodeInput(map['nodeRoleArn'], pulumi.decodeString),
    );
  }
}

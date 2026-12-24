import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for the compute capability of your EKS Auto Mode cluster.
class const ClusterComputeConfig({
  /// Configuration for node pools that defines the compute resources for your EKS Auto Mode cluster. Valid options are `general-purpose` and `system`.
  ///
  /// By default, the built-in `system` and `general-purpose` nodepools are enabled.
  final pulumi.Input<List<String>?>? nodePools,

  /// The ARN of the IAM Role EKS will assign to EC2 Managed Instances in your EKS Auto Mode cluster. This value cannot be changed after the compute capability of EKS Auto Mode is enabled.
  final pulumi.Input<String?>? nodeRoleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodePools': ?nodePools,
      'nodeRoleArn': ?nodeRoleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodePools: pulumi.decodeOptionalInput(
        map['nodePools'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      nodeRoleArn: pulumi.decodeOptionalInput(
        map['nodeRoleArn'],
        pulumi.decodeString,
      ),
    );
  }
}

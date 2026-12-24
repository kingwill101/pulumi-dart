import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_aws/ec2.dart' as pulumi_aws_ec2;
import 'package:pulumi_aws/eks.dart' as pulumi_aws_eks;

/// {@template pulumi_index_node_group_security_group_args_doc}
/// The set of arguments for NodeGroupSecurityGroup.
/// {@endtemplate}
/// {@macro pulumi_index_node_group_security_group_args_doc}
class const NodeGroupSecurityGroupArgs({
  /// The security group associated with the EKS cluster.
  required final pulumi.Input<pulumi_aws_ec2.SecurityGroup>
  clusterSecurityGroup,

  /// The EKS cluster associated with the worker node group
  required final pulumi.Input<pulumi_aws_eks.Cluster> eksCluster,

  /// Key-value mapping of tags to apply to this security group.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The VPC in which to create the worker node group.
  required final pulumi.Input<String> vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterSecurityGroup': clusterSecurityGroup,
      'eksCluster': eksCluster,
      'tags': ?tags,
      'vpcId': vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterSecurityGroup: pulumi.decodeInput(
        map['clusterSecurityGroup'],
        (value) => value as pulumi_aws_ec2.SecurityGroup,
      ),
      eksCluster: pulumi.decodeInput(
        map['eksCluster'],
        (value) => value as pulumi_aws_eks.Cluster,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeInput(map['vpcId'], pulumi.decodeString),
    );
  }
}

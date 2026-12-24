import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_aws/autoscaling.dart' as pulumi_aws_autoscaling;
import 'package:pulumi_aws/ec2.dart' as pulumi_aws_ec2;

/// NodeGroupData describes the resources created for the given NodeGroup.
class const NodeGroupData({
  /// The AutoScalingGroup for the node group.
  required final pulumi.Input<pulumi_aws_autoscaling.Group> autoScalingGroup,

  /// The additional security groups for the node group that captures user-specific rules.
  required final pulumi.Input<List<pulumi_aws_ec2.SecurityGroup>>
  extraNodeSecurityGroups,

  /// The security group for the node group to communicate with the cluster.
  required final pulumi.Input<pulumi_aws_ec2.SecurityGroup> nodeSecurityGroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoScalingGroup': autoScalingGroup,
      'extraNodeSecurityGroups': extraNodeSecurityGroups,
      'nodeSecurityGroup': nodeSecurityGroup,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoScalingGroup: pulumi.decodeInput(
        map['autoScalingGroup'],
        (value) => value as pulumi_aws_autoscaling.Group,
      ),
      extraNodeSecurityGroups: pulumi.decodeInput(
        map['extraNodeSecurityGroups'],
        (value) => pulumi.decodeList(
          value,
          (value) => value as pulumi_aws_ec2.SecurityGroup,
        ),
      ),
      nodeSecurityGroup: pulumi.decodeInput(
        map['nodeSecurityGroup'],
        (value) => value as pulumi_aws_ec2.SecurityGroup,
      ),
    );
  }
}

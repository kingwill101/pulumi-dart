import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_aws/eks.dart' as pulumi_aws_eks;

/// Defines how Kubernetes pods are executed in Fargate. See aws.eks.FargateProfileArgs for reference.
class const FargateProfile({
  /// Specify a custom role to use for executing pods in Fargate. Defaults to creating a new role with the `arn:aws:iam::aws:policy/AmazonEKSFargatePodExecutionRolePolicy` policy attached.
  final pulumi.Input<String?>? podExecutionRoleArn,

  /// Specify the namespace and label selectors to use for launching pods into Fargate.
  final pulumi.Input<List<pulumi_aws_eks.FargateProfileSelector>?>? selectors,

  /// Specify the subnets in which to execute Fargate tasks for pods. Defaults to the private subnets associated with the cluster.
  final pulumi.Input<List<String>?>? subnetIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'podExecutionRoleArn': ?podExecutionRoleArn,
      'selectors':
          ?pulumi.Input.mapOptionalInputValue<
            List<pulumi_aws_eks.FargateProfileSelector>,
            List<Map<String, dynamic>>
          >(
            selectors,
            (value) =>
                pulumi.Input.encodeList<
                  pulumi_aws_eks.FargateProfileSelector,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subnetIds': ?subnetIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      podExecutionRoleArn: pulumi.decodeOptionalInput(
        map['podExecutionRoleArn'],
        pulumi.decodeString,
      ),
      selectors: pulumi.decodeOptionalInput(
        map['selectors'],
        (value) => pulumi.decodeObjectList(
          value,
          pulumi_aws_eks.FargateProfileSelector.fromMap,
        ),
      ),
      subnetIds: pulumi.decodeOptionalInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

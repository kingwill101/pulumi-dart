// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fargate_profile_selector.dart';

/// {@template pulumi_eks_fargate_profile_fargate_profile_args_doc}
/// The set of arguments for FargateProfile.
/// {@endtemplate}
/// {@macro pulumi_eks_fargate_profile_fargate_profile_args_doc}
class const FargateProfileArgs({
  /// Name of the EKS Cluster.
  required final pulumi.Input<String> clusterName,

  /// Name of the EKS Fargate Profile.
  final pulumi.Input<String?>? fargateProfileName,

  /// ARN of the IAM Role that provides permissions for the EKS Fargate Profile.
  required final pulumi.Input<String> podExecutionRoleArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block(s) for selecting Kubernetes Pods to execute with this EKS Fargate Profile. Detailed below.
  required final pulumi.Input<List<FargateProfileSelector>> selectors,

  /// Identifiers of private EC2 Subnets to associate with the EKS Fargate Profile. These subnets must have the following resource tag: `kubernetes.io/cluster/CLUSTER_NAME` (where `CLUSTER_NAME` is replaced with the name of the EKS Cluster).
  ///
  /// The following arguments are optional:
  final pulumi.Input<List<String>?>? subnetIds,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'fargateProfileName': ?fargateProfileName,
      'podExecutionRoleArn': podExecutionRoleArn,
      'region': ?region,
      'selectors':
          pulumi.Input.mapInputValue<
            List<FargateProfileSelector>,
            List<Map<String, dynamic>>
          >(
            selectors,
            (value) =>
                pulumi.Input.encodeList<
                  FargateProfileSelector,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subnetIds': ?subnetIds,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      fargateProfileName: pulumi.decodeOptionalInput(
        map['fargateProfileName'],
        pulumi.decodeString,
      ),
      podExecutionRoleArn: pulumi.decodeInput(
        map['podExecutionRoleArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      selectors: pulumi.decodeInput(
        map['selectors'],
        (value) =>
            pulumi.decodeObjectList(value, FargateProfileSelector.fromMap),
      ),
      subnetIds: pulumi.decodeOptionalInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

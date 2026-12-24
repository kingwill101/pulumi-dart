// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fargate_profile_selector.dart';

/// Input properties used for looking up and filtering FargateProfile resources.
class const FargateProfileState({
  /// ARN of the EKS Fargate Profile.
  final pulumi.Input<String?>? arn,

  /// Name of the EKS Cluster.
  final pulumi.Input<String?>? clusterName,

  /// Name of the EKS Fargate Profile.
  final pulumi.Input<String?>? fargateProfileName,

  /// ARN of the IAM Role that provides permissions for the EKS Fargate Profile.
  final pulumi.Input<String?>? podExecutionRoleArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block(s) for selecting Kubernetes Pods to execute with this EKS Fargate Profile. Detailed below.
  final pulumi.Input<List<FargateProfileSelector>?>? selectors,

  /// Status of the EKS Fargate Profile.
  final pulumi.Input<String?>? status,

  /// Identifiers of private EC2 Subnets to associate with the EKS Fargate Profile. These subnets must have the following resource tag: `kubernetes.io/cluster/CLUSTER_NAME` (where `CLUSTER_NAME` is replaced with the name of the EKS Cluster).
  ///
  /// The following arguments are optional:
  final pulumi.Input<List<String>?>? subnetIds,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'clusterName': ?clusterName,
      'fargateProfileName': ?fargateProfileName,
      'podExecutionRoleArn': ?podExecutionRoleArn,
      'region': ?region,
      'selectors':
          ?pulumi.Input.mapOptionalInputValue<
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
      'status': ?status,
      'subnetIds': ?subnetIds,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      clusterName: pulumi.decodeOptionalInput(
        map['clusterName'],
        pulumi.decodeString,
      ),
      fargateProfileName: pulumi.decodeOptionalInput(
        map['fargateProfileName'],
        pulumi.decodeString,
      ),
      podExecutionRoleArn: pulumi.decodeOptionalInput(
        map['podExecutionRoleArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      selectors: pulumi.decodeOptionalInput(
        map['selectors'],
        (value) =>
            pulumi.decodeObjectList(value, FargateProfileSelector.fromMap),
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      subnetIds: pulumi.decodeOptionalInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eks_pod_identity_association_pod_identity_association_args_doc}
/// The set of arguments for PodIdentityAssociation.
/// {@endtemplate}
/// {@macro pulumi_eks_pod_identity_association_pod_identity_association_args_doc}
class const PodIdentityAssociationArgs({
  /// The name of the cluster to create the association in.
  required final pulumi.Input<String> clusterName,

  /// Disable the tags that are automatically added to role session by Amazon EKS. Must be set to `true` when `policy` is specified.
  final pulumi.Input<bool?>? disableSessionTags,

  /// The name of the Kubernetes namespace inside the cluster to create the association in. The service account and the pods that use the service account must be in this namespace.
  required final pulumi.Input<String> namespace,

  /// An IAM policy in JSON format (as an escaped string) that applies additional restrictions to this Pod Identity association beyond the IAM policies attached to the IAM role. The effective permissions are the intersection of the role's policies and this policy, allowing you to enforce least privilege across multiple associations that share the same role. Requires `disableSessionTags = true`.
  final pulumi.Input<String?>? policy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the IAM role to associate with the service account. The EKS Pod Identity agent manages credentials to assume this role for applications in the containers in the pods that use this service account.
  required final pulumi.Input<String> roleArn,

  /// The name of the Kubernetes service account inside the cluster to associate the IAM credentials with.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> serviceAccount,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// ARN of the IAM role to be chained to the the IAM role specified as `roleArn`.
  final pulumi.Input<String?>? targetRoleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'disableSessionTags': ?disableSessionTags,
      'namespace': namespace,
      'policy': ?policy,
      'region': ?region,
      'roleArn': roleArn,
      'serviceAccount': serviceAccount,
      'tags': ?tags,
      'targetRoleArn': ?targetRoleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      disableSessionTags: pulumi.decodeOptionalInput(
        map['disableSessionTags'],
        pulumi.decodeBool,
      ),
      namespace: pulumi.decodeInput(map['namespace'], pulumi.decodeString),
      policy: pulumi.decodeOptionalInput(map['policy'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      serviceAccount: pulumi.decodeInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetRoleArn: pulumi.decodeOptionalInput(
        map['targetRoleArn'],
        pulumi.decodeString,
      ),
    );
  }
}

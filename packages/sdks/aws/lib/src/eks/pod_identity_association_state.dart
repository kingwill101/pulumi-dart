// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering PodIdentityAssociation resources.
class const PodIdentityAssociationState({
  /// ARN of the association.
  final pulumi.Input<String?>? associationArn,

  /// The ID of the association.
  final pulumi.Input<String?>? associationId,

  /// The name of the cluster to create the association in.
  final pulumi.Input<String?>? clusterName,

  /// Disable the tags that are automatically added to role session by Amazon EKS. Must be set to `true` when `policy` is specified.
  final pulumi.Input<bool?>? disableSessionTags,

  /// The unique identifier for this association for a target IAM role. You put this value in the trust policy of the target role, in a Condition to match the sts.ExternalId.
  final pulumi.Input<String?>? externalId,

  /// The name of the Kubernetes namespace inside the cluster to create the association in. The service account and the pods that use the service account must be in this namespace.
  final pulumi.Input<String?>? namespace,

  /// An IAM policy in JSON format (as an escaped string) that applies additional restrictions to this Pod Identity association beyond the IAM policies attached to the IAM role. The effective permissions are the intersection of the role's policies and this policy, allowing you to enforce least privilege across multiple associations that share the same role. Requires `disableSessionTags = true`.
  final pulumi.Input<String?>? policy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the IAM role to associate with the service account. The EKS Pod Identity agent manages credentials to assume this role for applications in the containers in the pods that use this service account.
  final pulumi.Input<String?>? roleArn,

  /// The name of the Kubernetes service account inside the cluster to associate the IAM credentials with.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? serviceAccount,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// ARN of the IAM role to be chained to the the IAM role specified as `roleArn`.
  final pulumi.Input<String?>? targetRoleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associationArn': ?associationArn,
      'associationId': ?associationId,
      'clusterName': ?clusterName,
      'disableSessionTags': ?disableSessionTags,
      'externalId': ?externalId,
      'namespace': ?namespace,
      'policy': ?policy,
      'region': ?region,
      'roleArn': ?roleArn,
      'serviceAccount': ?serviceAccount,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'targetRoleArn': ?targetRoleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associationArn: pulumi.decodeOptionalInput(
        map['associationArn'],
        pulumi.decodeString,
      ),
      associationId: pulumi.decodeOptionalInput(
        map['associationId'],
        pulumi.decodeString,
      ),
      clusterName: pulumi.decodeOptionalInput(
        map['clusterName'],
        pulumi.decodeString,
      ),
      disableSessionTags: pulumi.decodeOptionalInput(
        map['disableSessionTags'],
        pulumi.decodeBool,
      ),
      externalId: pulumi.decodeOptionalInput(
        map['externalId'],
        pulumi.decodeString,
      ),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      policy: pulumi.decodeOptionalInput(map['policy'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      serviceAccount: pulumi.decodeOptionalInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetRoleArn: pulumi.decodeOptionalInput(
        map['targetRoleArn'],
        pulumi.decodeString,
      ),
    );
  }
}

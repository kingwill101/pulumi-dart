// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'addon_namespace_config.dart';
import 'addon_pod_identity_association.dart';

/// Input properties used for looking up and filtering Addon resources.
class const AddonState({
  /// Name of the EKS add-on. The name must match one of
  /// the names returned by [describe-addon-versions](https://docs.aws.amazon.com/cli/latest/reference/eks/describe-addon-versions.html).
  final pulumi.Input<String?>? addonName,

  /// The version of the EKS add-on. The version must
  /// match one of the versions returned by [describe-addon-versions](https://docs.aws.amazon.com/cli/latest/reference/eks/describe-addon-versions.html).
  final pulumi.Input<String?>? addonVersion,

  /// ARN of the EKS add-on.
  final pulumi.Input<String?>? arn,

  /// Name of the EKS Cluster.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? clusterName,

  /// Custom configuration values for addons with single JSON string. This JSON string value must match the JSON schema derived from [describe-addon-configuration](https://docs.aws.amazon.com/cli/latest/reference/eks/describe-addon-configuration.html).
  final pulumi.Input<String?>? configurationValues,

  /// Date and time in [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8) that the EKS add-on was created.
  final pulumi.Input<String?>? createdAt,

  /// Date and time in [RFC3339 format](https://tools.ietf.org/html/rfc3339#section-5.8) that the EKS add-on was updated.
  final pulumi.Input<String?>? modifiedAt,

  /// Namespace configuration for the add-on. See `namespaceConfig` below for details.
  final pulumi.Input<AddonNamespaceConfig?>? namespaceConfig,

  /// Configuration block with EKS Pod Identity association settings. See `podIdentityAssociation` below for details.
  final pulumi.Input<List<AddonPodIdentityAssociation>?>?
  podIdentityAssociations,

  /// Indicates if you want to preserve the created resources when deleting the EKS add-on.
  final pulumi.Input<bool?>? preserve,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// How to resolve field value conflicts when migrating a self-managed add-on to an Amazon EKS add-on. Valid values are `NONE` and `OVERWRITE`. For more details see the [CreateAddon](https://docs.aws.amazon.com/eks/latest/APIReference/API_CreateAddon.html) API Documentation.
  final pulumi.Input<String?>? resolveConflictsOnCreate,

  /// How to resolve field value conflicts for an Amazon EKS add-on if you've changed a value from the Amazon EKS default value. Valid values are `NONE`, `OVERWRITE`, and `PRESERVE`. For more details see the [UpdateAddon](https://docs.aws.amazon.com/eks/latest/APIReference/API_UpdateAddon.html) API Documentation.
  final pulumi.Input<String?>? resolveConflictsOnUpdate,

  /// ARN of an
  /// existing IAM role to bind to the add-on's service account. The role must be
  /// assigned the IAM permissions required by the add-on. If you don't specify
  /// an existing IAM role, then the add-on uses the permissions assigned to the node
  /// IAM role. For more information, see [Amazon EKS node IAM role](https://docs.aws.amazon.com/eks/latest/userguide/create-node-role.html)
  /// in the Amazon EKS User Guide.
  ///
  /// &gt; **Note:** To specify an existing IAM role, you must have an IAM OpenID Connect (OIDC)
  /// provider created for your cluster. For more information, [see Enabling IAM roles
  /// for service accounts on your cluster](https://docs.aws.amazon.com/eks/latest/userguide/enable-iam-roles-for-service-accounts.html)
  /// in the Amazon EKS User Guide.
  final pulumi.Input<String?>? serviceAccountRoleArn,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// (Optional) Key-value map of resource tags, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addonName': ?addonName,
      'addonVersion': ?addonVersion,
      'arn': ?arn,
      'clusterName': ?clusterName,
      'configurationValues': ?configurationValues,
      'createdAt': ?createdAt,
      'modifiedAt': ?modifiedAt,
      'namespaceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AddonNamespaceConfig,
            Map<String, dynamic>
          >(namespaceConfig, (value) => value.toMap()),
      'podIdentityAssociations':
          ?pulumi.Input.mapOptionalInputValue<
            List<AddonPodIdentityAssociation>,
            List<Map<String, dynamic>>
          >(
            podIdentityAssociations,
            (value) =>
                pulumi.Input.encodeList<
                  AddonPodIdentityAssociation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'preserve': ?preserve,
      'region': ?region,
      'resolveConflictsOnCreate': ?resolveConflictsOnCreate,
      'resolveConflictsOnUpdate': ?resolveConflictsOnUpdate,
      'serviceAccountRoleArn': ?serviceAccountRoleArn,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addonName: pulumi.decodeOptionalInput(
        map['addonName'],
        pulumi.decodeString,
      ),
      addonVersion: pulumi.decodeOptionalInput(
        map['addonVersion'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      clusterName: pulumi.decodeOptionalInput(
        map['clusterName'],
        pulumi.decodeString,
      ),
      configurationValues: pulumi.decodeOptionalInput(
        map['configurationValues'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      modifiedAt: pulumi.decodeOptionalInput(
        map['modifiedAt'],
        pulumi.decodeString,
      ),
      namespaceConfig: pulumi.decodeOptionalObjectInput(
        map['namespaceConfig'],
        AddonNamespaceConfig.fromMap,
      ),
      podIdentityAssociations: pulumi.decodeOptionalInput(
        map['podIdentityAssociations'],
        (value) =>
            pulumi.decodeObjectList(value, AddonPodIdentityAssociation.fromMap),
      ),
      preserve: pulumi.decodeOptionalInput(map['preserve'], pulumi.decodeBool),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resolveConflictsOnCreate: pulumi.decodeOptionalInput(
        map['resolveConflictsOnCreate'],
        pulumi.decodeString,
      ),
      resolveConflictsOnUpdate: pulumi.decodeOptionalInput(
        map['resolveConflictsOnUpdate'],
        pulumi.decodeString,
      ),
      serviceAccountRoleArn: pulumi.decodeOptionalInput(
        map['serviceAccountRoleArn'],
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
    );
  }
}

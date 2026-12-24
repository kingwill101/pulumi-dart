// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_aws/iam.dart' as pulumi_aws_iam;

/// The set of arguments for constructing a Role resource and Policy attachments.
class const RoleWithPolicy({
  /// Description of the role.
  final pulumi.Input<String?>? description,

  /// Whether to force detaching any policies the role has before destroying it. Defaults to `false`.
  final pulumi.Input<bool?>? forceDetachPolicies,

  /// Configuration block defining an exclusive set of IAM inline policies associated with the IAM role. See below. If no blocks are configured, Pulumi will not manage any inline policies in this resource. Configuring one empty block (i.e., `inlinePolicy {}`) will cause Pulumi to remove _all_ inline policies added out of band on `apply`.
  final pulumi.Input<List<pulumi_aws_iam.RoleInlinePolicy>?>? inlinePolicies,

  /// Set of exclusive IAM managed policy ARNs to attach to the IAM role. If this attribute is not configured, Pulumi will ignore policy attachments to this resource. When configured, Pulumi will align the role's managed policy attachments with this set by attaching or detaching managed policies. Configuring an empty set (i.e., `managedPolicyArns = []`) will cause Pulumi to remove _all_ managed policy attachments.
  final pulumi.Input<List<String>?>? managedPolicyArns,

  /// Maximum session duration (in seconds) that you want to set for the specified role. If you do not specify a value for this setting, the default maximum of one hour is applied. This setting can have a value from 1 hour to 12 hours.
  final pulumi.Input<int?>? maxSessionDuration,

  /// Friendly name of the role. If omitted, the provider will assign a random, unique name. See [IAM Identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_Identifiers.html) for more information.
  final pulumi.Input<String?>? name,

  /// Creates a unique friendly name beginning with the specified prefix. Conflicts with `name`.
  final pulumi.Input<String?>? namePrefix,

  /// Path to the role. See [IAM Identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/Using_Identifiers.html) for more information.
  final pulumi.Input<String?>? path,

  /// ARN of the policy that is used to set the permissions boundary for the role.
  final pulumi.Input<String?>? permissionsBoundary,

  /// ARNs of the policies to attach to the created role.
  final pulumi.Input<List<String>?>? policyArns,

  /// Key-value mapping of tags for the IAM role. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'forceDetachPolicies': ?forceDetachPolicies,
      'inlinePolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<pulumi_aws_iam.RoleInlinePolicy>,
            List<Map<String, dynamic>>
          >(
            inlinePolicies,
            (value) =>
                pulumi.Input.encodeList<
                  pulumi_aws_iam.RoleInlinePolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'managedPolicyArns': ?managedPolicyArns,
      'maxSessionDuration': ?maxSessionDuration,
      'name': ?name,
      'namePrefix': ?namePrefix,
      'path': ?path,
      'permissionsBoundary': ?permissionsBoundary,
      'policyArns': ?policyArns,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      forceDetachPolicies: pulumi.decodeOptionalInput(
        map['forceDetachPolicies'],
        pulumi.decodeBool,
      ),
      inlinePolicies: pulumi.decodeOptionalInput(
        map['inlinePolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          pulumi_aws_iam.RoleInlinePolicy.fromMap,
        ),
      ),
      managedPolicyArns: pulumi.decodeOptionalInput(
        map['managedPolicyArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maxSessionDuration: pulumi.decodeOptionalInput(
        map['maxSessionDuration'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptionalInput(
        map['namePrefix'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      permissionsBoundary: pulumi.decodeOptionalInput(
        map['permissionsBoundary'],
        pulumi.decodeString,
      ),
      policyArns: pulumi.decodeOptionalInput(
        map['policyArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

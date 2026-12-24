import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_document.dart';
import 'role_inline_policy.dart';

/// Input properties used for looking up and filtering Role resources.
class const RoleState({
  /// ARN specifying the role.
  final pulumi.Input<String?>? arn,

  /// Policy that grants an entity permission to assume the role.
  ///
  /// &gt; **NOTE:** The `assumeRolePolicy` is very similar to but slightly different than a standard IAM policy and cannot use an `aws.iam.Policy` resource.  However, it _can_ use an `aws.iam.getPolicyDocument` data source. See the example above of how this works.
  ///
  /// The following arguments are optional:
  final pulumi.Input<dynamic>? assumeRolePolicy,

  /// Creation date of the IAM role.
  final pulumi.Input<String?>? createDate,

  /// Description of the role.
  final pulumi.Input<String?>? description,

  /// Whether to force detaching any policies the role has before destroying it. Defaults to `false`.
  final pulumi.Input<bool?>? forceDetachPolicies,

  /// Configuration block defining an exclusive set of IAM inline policies associated with the IAM role. See below. If no blocks are configured, Pulumi will not manage any inline policies in this resource. Configuring one empty block (i.e., `inlinePolicy {}`) will cause Pulumi to remove _all_ inline policies added out of band on `apply`.
  final pulumi.Input<List<RoleInlinePolicy>?>? inlinePolicies,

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

  /// Key-value mapping of tags for the IAM role. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Stable and unique string identifying the role.
  final pulumi.Input<String?>? uniqueId,
}) {
  /// Typed view of [assumeRolePolicy].
  pulumi.Output<pulumi.Union<String, PolicyDocument>?>?
  get assumeRolePolicyValue =>
      assumeRolePolicy?.toOutput().apply<pulumi.Union<String, PolicyDocument>?>(
        (value) => switch (value) {
          null => null,
          String item => pulumi.Union<String, PolicyDocument>.fromT0(item),
          PolicyDocument item => pulumi.Union<String, PolicyDocument>.fromT1(
            item,
          ),
          Map item => pulumi.Union<String, PolicyDocument>.fromT1(
            pulumi.decodeObject(item, PolicyDocument.fromMap),
          ),
          _ => throw FormatException('Invalid value for assumeRolePolicy'),
        },
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'assumeRolePolicy': ?assumeRolePolicy,
      'createDate': ?createDate,
      'description': ?description,
      'forceDetachPolicies': ?forceDetachPolicies,
      'inlinePolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<RoleInlinePolicy>,
            List<Map<String, dynamic>>
          >(
            inlinePolicies,
            (value) =>
                pulumi.Input.encodeList<RoleInlinePolicy, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'managedPolicyArns': ?managedPolicyArns,
      'maxSessionDuration': ?maxSessionDuration,
      'name': ?name,
      'namePrefix': ?namePrefix,
      'path': ?path,
      'permissionsBoundary': ?permissionsBoundary,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'uniqueId': ?uniqueId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      assumeRolePolicy: pulumi.decodeOptionalInput(
        map['assumeRolePolicy'],
        (value) => value,
      ),
      createDate: pulumi.decodeOptionalInput(
        map['createDate'],
        pulumi.decodeString,
      ),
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
        (value) => pulumi.decodeObjectList(value, RoleInlinePolicy.fromMap),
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
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      uniqueId: pulumi.decodeOptionalInput(
        map['uniqueId'],
        pulumi.decodeString,
      ),
    );
  }
}

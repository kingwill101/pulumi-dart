// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'lifecycle_policy_policy_details.dart';

/// {@template pulumi_dlm_lifecycle_policy_lifecycle_policy_args_doc}
/// The set of arguments for LifecyclePolicy.
/// {@endtemplate}
/// {@macro pulumi_dlm_lifecycle_policy_lifecycle_policy_args_doc}
class const LifecyclePolicyArgs({
  /// Specify the type of default policy to create. valid values are `VOLUME` or `INSTANCE`.
  final pulumi.Input<String?>? defaultPolicy,

  /// A description for the DLM lifecycle policy.
  required final pulumi.Input<String> description,

  /// The ARN of an IAM role that is able to be assumed by the DLM service.
  required final pulumi.Input<String> executionRoleArn,

  /// See the `policyDetails` configuration block. Max of 1.
  required final pulumi.Input<LifecyclePolicyPolicyDetails> policyDetails,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Whether the lifecycle policy should be enabled or disabled. `ENABLED` or `DISABLED` are valid values. Defaults to `ENABLED`.
  final pulumi.Input<String?>? state,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultPolicy': ?defaultPolicy,
      'description': description,
      'executionRoleArn': executionRoleArn,
      'policyDetails':
          pulumi.Input.mapInputValue<
            LifecyclePolicyPolicyDetails,
            Map<String, dynamic>
          >(policyDetails, (value) => value.toMap()),
      'region': ?region,
      'state': ?state,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultPolicy: pulumi.decodeOptionalInput(
        map['defaultPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      executionRoleArn: pulumi.decodeInput(
        map['executionRoleArn'],
        pulumi.decodeString,
      ),
      policyDetails: pulumi.decodeObjectInput(
        map['policyDetails'],
        LifecyclePolicyPolicyDetails.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

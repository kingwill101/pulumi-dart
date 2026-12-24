// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_pinpoint_smsvoicev2_resource_policy_smsvoicev2_resource_policy_args_doc}
/// The set of arguments for Smsvoicev2ResourcePolicy.
/// {@endtemplate}
/// {@macro pulumi_pinpoint_smsvoicev2_resource_policy_smsvoicev2_resource_policy_args_doc}
class const Smsvoicev2ResourcePolicyArgs({
  /// Resource-based policy document in JSON format.
  required final pulumi.Input<String> policy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/cli/latest/userguide/cli-configure-options.html#cli-configure-options-region). Defaults to the region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the End User Messaging SMS resource — phone number, opt-out list, pool, or sender ID — to attach the policy to.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> resourceArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policy': policy,
      'region': ?region,
      'resourceArn': resourceArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policy: pulumi.decodeInput(map['policy'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceArn: pulumi.decodeInput(map['resourceArn'], pulumi.decodeString),
    );
  }
}

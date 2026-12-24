// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_redshiftserverless_resource_policy_resource_policy_args_doc}
/// The set of arguments for ResourcePolicy.
/// {@endtemplate}
/// {@macro pulumi_redshiftserverless_resource_policy_resource_policy_args_doc}
class const ResourcePolicyArgs({
  /// The policy to create or update. For example, the following policy grants a user authorization to restore a snapshot.
  required final pulumi.Input<String> policy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the account to create or update a resource policy for.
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

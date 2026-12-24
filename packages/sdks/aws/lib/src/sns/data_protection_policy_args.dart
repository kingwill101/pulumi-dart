// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sns_data_protection_policy_data_protection_policy_args_doc}
/// The set of arguments for DataProtectionPolicy.
/// {@endtemplate}
/// {@macro pulumi_sns_data_protection_policy_data_protection_policy_args_doc}
class const DataProtectionPolicyArgs({
  /// The ARN of the SNS topic
  required final pulumi.Input<String> arn,

  /// The fully-formed AWS policy as JSON. For more information about building AWS IAM policy documents with this provider, see the AWS IAM Policy Document Guide.
  required final pulumi.Input<String> policy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'arn': arn, 'policy': policy, 'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      policy: pulumi.decodeInput(map['policy'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}

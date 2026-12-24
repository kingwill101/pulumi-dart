import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_document.dart';

/// {@template pulumi_cloudwatch_log_resource_policy_log_resource_policy_args_doc}
/// The set of arguments for LogResourcePolicy.
/// {@endtemplate}
/// {@macro pulumi_cloudwatch_log_resource_policy_log_resource_policy_args_doc}
class const LogResourcePolicyArgs({
  /// Details of the resource policy, including the identity of the principal that is enabled to put logs to this account. This is formatted as a JSON string. Maximum length of 5120 characters.
  required final pulumi.Input<dynamic> policyDocument,

  /// Name of the resource policy. Exactly one of `policyName` or `resourceArn` must be specified and this argument is required for account-scoped policies. Note that the number of resource policies without `resourceArn` is limited to 10 per region.
  final pulumi.Input<String?>? policyName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the CloudWatch Logs resource to which the resource policy is attached. Exactly one of `policyName` or `resourceArn` must be specified and this argument is required for resource-scoped policies. Only one policy can be attached per log group resource ARN.
  final pulumi.Input<String?>? resourceArn,
}) {
  /// Typed view of [policyDocument].
  pulumi.Output<pulumi.Union<String, PolicyDocument>> get policyDocumentValue =>
      policyDocument.toOutput().apply<pulumi.Union<String, PolicyDocument>>(
        (value) => switch (value) {
          String item => pulumi.Union<String, PolicyDocument>.fromT0(item),
          PolicyDocument item => pulumi.Union<String, PolicyDocument>.fromT1(
            item,
          ),
          Map item => pulumi.Union<String, PolicyDocument>.fromT1(
            pulumi.decodeObject(item, PolicyDocument.fromMap),
          ),
          _ => throw FormatException('Invalid value for policyDocument'),
        },
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyDocument': policyDocument,
      'policyName': ?policyName,
      'region': ?region,
      'resourceArn': ?resourceArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyDocument: pulumi.decodeInput(
        map['policyDocument'],
        (value) => value,
      ),
      policyName: pulumi.decodeOptionalInput(
        map['policyName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceArn: pulumi.decodeOptionalInput(
        map['resourceArn'],
        pulumi.decodeString,
      ),
    );
  }
}

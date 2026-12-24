import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_document.dart';

/// Input properties used for looking up and filtering LogResourcePolicy resources.
class const LogResourcePolicyState({
  /// Details of the resource policy, including the identity of the principal that is enabled to put logs to this account. This is formatted as a JSON string. Maximum length of 5120 characters.
  final pulumi.Input<dynamic>? policyDocument,

  /// Name of the resource policy. Exactly one of `policyName` or `resourceArn` must be specified and this argument is required for account-scoped policies. Note that the number of resource policies without `resourceArn` is limited to 10 per region.
  final pulumi.Input<String?>? policyName,

  /// Scope of the resource policy (`ACCOUNT` or `RESOURCE`).
  final pulumi.Input<String?>? policyScope,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the CloudWatch Logs resource to which the resource policy is attached. Exactly one of `policyName` or `resourceArn` must be specified and this argument is required for resource-scoped policies. Only one policy can be attached per log group resource ARN.
  final pulumi.Input<String?>? resourceArn,

  /// Revision ID of the resource policy. Only populated for resource-scoped policies.
  final pulumi.Input<String?>? revisionId,
}) {
  /// Typed view of [policyDocument].
  pulumi.Output<pulumi.Union<String, PolicyDocument>?>?
  get policyDocumentValue =>
      policyDocument?.toOutput().apply<pulumi.Union<String, PolicyDocument>?>(
        (value) => switch (value) {
          null => null,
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
      'policyDocument': ?policyDocument,
      'policyName': ?policyName,
      'policyScope': ?policyScope,
      'region': ?region,
      'resourceArn': ?resourceArn,
      'revisionId': ?revisionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyDocument: pulumi.decodeOptionalInput(
        map['policyDocument'],
        (value) => value,
      ),
      policyName: pulumi.decodeOptionalInput(
        map['policyName'],
        pulumi.decodeString,
      ),
      policyScope: pulumi.decodeOptionalInput(
        map['policyScope'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceArn: pulumi.decodeOptionalInput(
        map['resourceArn'],
        pulumi.decodeString,
      ),
      revisionId: pulumi.decodeOptionalInput(
        map['revisionId'],
        pulumi.decodeString,
      ),
    );
  }
}

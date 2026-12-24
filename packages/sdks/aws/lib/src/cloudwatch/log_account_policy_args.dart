// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudwatch_log_account_policy_log_account_policy_args_doc}
/// The set of arguments for LogAccountPolicy.
/// {@endtemplate}
/// {@macro pulumi_cloudwatch_log_account_policy_log_account_policy_args_doc}
class const LogAccountPolicyArgs({
  /// Text of the account policy. Refer to the [AWS docs](https://docs.aws.amazon.com/cli/latest/reference/logs/put-account-policy.html) for more information.
  required final pulumi.Input<String> policyDocument,

  /// Name of the account policy.
  required final pulumi.Input<String> policyName,

  /// Type of account policy. One of `DATA_PROTECTION_POLICY`, `SUBSCRIPTION_FILTER_POLICY`, `FIELD_INDEX_POLICY` or `TRANSFORMER_POLICY`. You can have one account policy per type in an account.
  required final pulumi.Input<String> policyType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Currently defaults to and only accepts the value: `ALL`.
  final pulumi.Input<String?>? scope,

  /// Criteria for applying a subscription filter policy to a selection of log groups. The only allowable criteria selector is `LogGroupName NOT IN []`.
  final pulumi.Input<String?>? selectionCriteria,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policyDocument': policyDocument,
      'policyName': policyName,
      'policyType': policyType,
      'region': ?region,
      'scope': ?scope,
      'selectionCriteria': ?selectionCriteria,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyDocument: pulumi.decodeInput(
        map['policyDocument'],
        pulumi.decodeString,
      ),
      policyName: pulumi.decodeInput(map['policyName'], pulumi.decodeString),
      policyType: pulumi.decodeInput(map['policyType'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
      selectionCriteria: pulumi.decodeOptionalInput(
        map['selectionCriteria'],
        pulumi.decodeString,
      ),
    );
  }
}

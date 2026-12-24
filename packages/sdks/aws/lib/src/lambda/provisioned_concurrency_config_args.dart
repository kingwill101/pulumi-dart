// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_lambda_provisioned_concurrency_config_provisioned_concurrency_config_args_doc}
/// The set of arguments for ProvisionedConcurrencyConfig.
/// {@endtemplate}
/// {@macro pulumi_lambda_provisioned_concurrency_config_provisioned_concurrency_config_args_doc}
class const ProvisionedConcurrencyConfigArgs({
  /// Name or ARN of the Lambda Function.
  required final pulumi.Input<String> functionName,

  /// Amount of capacity to allocate. Must be greater than or equal to 1.
  required final pulumi.Input<int> provisionedConcurrentExecutions,

  /// Lambda Function version or Lambda Alias name.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> qualifier,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Whether to retain the provisioned concurrency configuration upon destruction. Defaults to `false`. If set to `true`, the resource is simply removed from state instead.
  final pulumi.Input<bool?>? skipDestroy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'functionName': functionName,
      'provisionedConcurrentExecutions': provisionedConcurrentExecutions,
      'qualifier': qualifier,
      'region': ?region,
      'skipDestroy': ?skipDestroy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      functionName: pulumi.decodeInput(
        map['functionName'],
        pulumi.decodeString,
      ),
      provisionedConcurrentExecutions: pulumi.decodeInput(
        map['provisionedConcurrentExecutions'],
        pulumi.decodeInt,
      ),
      qualifier: pulumi.decodeInput(map['qualifier'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      skipDestroy: pulumi.decodeOptionalInput(
        map['skipDestroy'],
        pulumi.decodeBool,
      ),
    );
  }
}

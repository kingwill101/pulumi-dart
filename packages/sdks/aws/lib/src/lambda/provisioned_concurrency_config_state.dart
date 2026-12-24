// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ProvisionedConcurrencyConfig resources.
class const ProvisionedConcurrencyConfigState({
  /// Name or ARN of the Lambda Function.
  final pulumi.Input<String?>? functionName,

  /// Amount of capacity to allocate. Must be greater than or equal to 1.
  final pulumi.Input<int?>? provisionedConcurrentExecutions,

  /// Lambda Function version or Lambda Alias name.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? qualifier,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Whether to retain the provisioned concurrency configuration upon destruction. Defaults to `false`. If set to `true`, the resource is simply removed from state instead.
  final pulumi.Input<bool?>? skipDestroy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'functionName': ?functionName,
      'provisionedConcurrentExecutions': ?provisionedConcurrentExecutions,
      'qualifier': ?qualifier,
      'region': ?region,
      'skipDestroy': ?skipDestroy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      functionName: pulumi.decodeOptionalInput(
        map['functionName'],
        pulumi.decodeString,
      ),
      provisionedConcurrentExecutions: pulumi.decodeOptionalInput(
        map['provisionedConcurrentExecutions'],
        pulumi.decodeInt,
      ),
      qualifier: pulumi.decodeOptionalInput(
        map['qualifier'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      skipDestroy: pulumi.decodeOptionalInput(
        map['skipDestroy'],
        pulumi.decodeBool,
      ),
    );
  }
}

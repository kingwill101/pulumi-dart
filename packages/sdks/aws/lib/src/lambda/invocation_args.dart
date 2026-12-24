// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_lambda_invocation_invocation_args_doc}
/// The set of arguments for Invocation.
/// {@endtemplate}
/// {@macro pulumi_lambda_invocation_invocation_args_doc}
class const InvocationArgs({
  /// Name of the Lambda function.
  required final pulumi.Input<String> functionName,

  /// JSON payload to the Lambda function.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> input,

  /// Lifecycle scope of the resource to manage. Valid values are `CREATE_ONLY` and `CRUD`. Defaults to `CREATE_ONLY`. `CREATE_ONLY` will invoke the function only on creation or replacement. `CRUD` will invoke the function on each lifecycle event, and augment the input JSON payload with additional lifecycle information.
  final pulumi.Input<String?>? lifecycleScope,

  /// Qualifier (i.e., version) of the Lambda function. Defaults to `$LATEST`.
  final pulumi.Input<String?>? qualifier,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Tenant ID to serve invocations from specified tenant.
  final pulumi.Input<String?>? tenantId,
  final pulumi.Input<String?>? terraformKey,

  /// Map of arbitrary keys and values that, when changed, will trigger a re-invocation.
  final pulumi.Input<Map<String, String>?>? triggers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'functionName': functionName,
      'input': input,
      'lifecycleScope': ?lifecycleScope,
      'qualifier': ?qualifier,
      'region': ?region,
      'tenantId': ?tenantId,
      'terraformKey': ?terraformKey,
      'triggers': ?triggers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      functionName: pulumi.decodeInput(
        map['functionName'],
        pulumi.decodeString,
      ),
      input: pulumi.decodeInput(map['input'], pulumi.decodeString),
      lifecycleScope: pulumi.decodeOptionalInput(
        map['lifecycleScope'],
        pulumi.decodeString,
      ),
      qualifier: pulumi.decodeOptionalInput(
        map['qualifier'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
      terraformKey: pulumi.decodeOptionalInput(
        map['terraformKey'],
        pulumi.decodeString,
      ),
      triggers: pulumi.decodeOptionalInput(
        map['triggers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

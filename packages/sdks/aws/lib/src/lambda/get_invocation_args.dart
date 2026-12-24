// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_lambda_get_invocation_get_invocation_args_doc}
/// Arguments for getInvocation.
/// {@endtemplate}
/// {@macro pulumi_lambda_get_invocation_get_invocation_args_doc}
class const GetInvocationArgs({
  /// Name of the Lambda function.
  required final pulumi.Input<String> functionName,

  /// String in JSON format that is passed as payload to the Lambda function.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> input,

  /// Qualifier (a.k.a version) of the Lambda function. Defaults to `$LATEST`.
  final pulumi.Input<String?>? qualifier,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Tenant ID to serve invocations from specified tenant.
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'functionName': functionName,
      'input': input,
      'qualifier': ?qualifier,
      'region': ?region,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      functionName: pulumi.decodeInput(
        map['functionName'],
        pulumi.decodeString,
      ),
      input: pulumi.decodeInput(map['input'], pulumi.decodeString),
      qualifier: pulumi.decodeOptionalInput(
        map['qualifier'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}

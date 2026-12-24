// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_lambda_get_function_url_get_function_url_args_doc}
/// Arguments for getFunctionUrl.
/// {@endtemplate}
/// {@macro pulumi_lambda_get_function_url_get_function_url_args_doc}
class const GetFunctionUrlArgs({
  /// Name or ARN of the Lambda function.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> functionName,

  /// Alias name or `$LATEST`.
  final pulumi.Input<String?>? qualifier,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'functionName': functionName,
      'qualifier': ?qualifier,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      functionName: pulumi.decodeInput(
        map['functionName'],
        pulumi.decodeString,
      ),
      qualifier: pulumi.decodeOptionalInput(
        map['qualifier'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}

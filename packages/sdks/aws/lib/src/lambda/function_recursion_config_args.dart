// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_lambda_function_recursion_config_function_recursion_config_args_doc}
/// The set of arguments for FunctionRecursionConfig.
/// {@endtemplate}
/// {@macro pulumi_lambda_function_recursion_config_function_recursion_config_args_doc}
class const FunctionRecursionConfigArgs({
  /// Name of the Lambda function.
  required final pulumi.Input<String> functionName,

  /// Lambda function recursion configuration. Valid values are `Allow` or `Terminate`.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> recursiveLoop,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'functionName': functionName,
      'recursiveLoop': recursiveLoop,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      functionName: pulumi.decodeInput(
        map['functionName'],
        pulumi.decodeString,
      ),
      recursiveLoop: pulumi.decodeInput(
        map['recursiveLoop'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}

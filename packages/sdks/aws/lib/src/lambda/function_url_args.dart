// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'function_url_cors.dart';

/// {@template pulumi_lambda_function_url_function_url_args_doc}
/// The set of arguments for FunctionUrl.
/// {@endtemplate}
/// {@macro pulumi_lambda_function_url_function_url_args_doc}
class const FunctionUrlArgs({
  /// Type of authentication that the function URL uses. Valid values are `AWS_IAM` and `NONE`.
  required final pulumi.Input<String> authorizationType,

  /// Cross-origin resource sharing (CORS) settings for the function URL. See below.
  final pulumi.Input<FunctionUrlCors?>? cors,

  /// Name or ARN of the Lambda function.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> functionName,

  /// How the Lambda function responds to an invocation. Valid values are `BUFFERED` (default) and `RESPONSE_STREAM`.
  final pulumi.Input<String?>? invokeMode,

  /// Alias name or `$LATEST`.
  final pulumi.Input<String?>? qualifier,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationType': authorizationType,
      'cors':
          ?pulumi.Input.mapOptionalInputValue<
            FunctionUrlCors,
            Map<String, dynamic>
          >(cors, (value) => value.toMap()),
      'functionName': functionName,
      'invokeMode': ?invokeMode,
      'qualifier': ?qualifier,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationType: pulumi.decodeInput(
        map['authorizationType'],
        pulumi.decodeString,
      ),
      cors: pulumi.decodeOptionalObjectInput(
        map['cors'],
        FunctionUrlCors.fromMap,
      ),
      functionName: pulumi.decodeInput(
        map['functionName'],
        pulumi.decodeString,
      ),
      invokeMode: pulumi.decodeOptionalInput(
        map['invokeMode'],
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

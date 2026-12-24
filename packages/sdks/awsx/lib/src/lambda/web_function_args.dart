// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_function_code.dart';
import 'web_function_runtime.dart';

/// {@template pulumi_lambda_web_function_args_doc}
/// The set of arguments for WebFunction.
/// {@endtemplate}
/// {@macro pulumi_lambda_web_function_args_doc}
class const WebFunctionArgs({
  /// Application code to deploy.
  required final pulumi.Input<WebFunctionCode> code,

  /// Version-qualified ARN of an existing network connector for VPC egress. Revisions using a
  /// connector support only HomeRegion endpoints. Keep the connector available for as long as any
  /// retained revision uses it.
  ///
  /// Default - No network connector.
  final pulumi.Input<String?>? egressNetworkConnectorVersionArn,

  /// Environment values included in each immutable revision. Pulumi secrets retain their Pulumi
  /// secret tracking, but AWS receives the resolved values. This is not runtime secret retrieval and
  /// does not prevent authorized AWS users from reading the configuration.
  ///
  /// Default - No application environment variables.
  final pulumi.Input<Map<String, String>?>? environmentVariables,

  /// Execution role assumed by the application. A supplied role must be in the function's account,
  /// trust lambda.amazonaws.com, and grant any AWS API access the application needs. AWSX adds
  /// scoped permissions for the central log group and its .local companions.
  ///
  /// Default - AWSX creates a role with scoped CloudWatch Logs permissions. Add application
  /// permissions separately.
  final pulumi.Input<String?>? executionRoleArn,

  /// Physical function name.
  ///
  /// Default - Automatically named by the AWS Native provider.
  final pulumi.Input<String?>? functionName,

  /// Maximum concurrent requests per execution environment. Must be an integer from 1 through 128.
  ///
  /// Default - AWS default of 64.
  final pulumi.Input<double?>? maxConcurrencyPerEnvironment,

  /// Runtime for the revision. Node.js loads index.js at the package root unless
  /// AWS_LAMBDA_NODEJS_ENTRYPOINT names another file. The application must listen on the host and
  /// port supplied in AWS_LAMBDA_HTTP_ENDPOINT.
  required final pulumi.Input<WebFunctionRuntime> runtime,

  /// Tags applied to the function and AWSX-created supporting resources that accept tags.
  ///
  /// Default - No additional tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Maximum duration of an HTTP request, in seconds. Must be an integer from 3 through 900.
  ///
  /// Default - AWS default of 30 seconds.
  final pulumi.Input<double?>? timeoutSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': pulumi.Input.mapInputValue<WebFunctionCode, Map<String, dynamic>>(
        code,
        (value) => value.toMap(),
      ),
      'egressNetworkConnectorVersionArn': ?egressNetworkConnectorVersionArn,
      'environmentVariables': ?environmentVariables,
      'executionRoleArn': ?executionRoleArn,
      'functionName': ?functionName,
      'maxConcurrencyPerEnvironment': ?maxConcurrencyPerEnvironment,
      'runtime': pulumi.Input.mapInputValue<WebFunctionRuntime, String>(
        runtime,
        (value) => value.wireValue,
      ),
      'tags': ?tags,
      'timeoutSeconds': ?timeoutSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeObjectInput(map['code'], WebFunctionCode.fromMap),
      egressNetworkConnectorVersionArn: pulumi.decodeOptionalInput(
        map['egressNetworkConnectorVersionArn'],
        pulumi.decodeString,
      ),
      environmentVariables: pulumi.decodeOptionalInput(
        map['environmentVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      executionRoleArn: pulumi.decodeOptionalInput(
        map['executionRoleArn'],
        pulumi.decodeString,
      ),
      functionName: pulumi.decodeOptionalInput(
        map['functionName'],
        pulumi.decodeString,
      ),
      maxConcurrencyPerEnvironment: pulumi.decodeOptionalInput(
        map['maxConcurrencyPerEnvironment'],
        pulumi.decodeNumber,
      ),
      runtime: pulumi.decodeEnumInput(
        map['runtime'],
        WebFunctionRuntime.fromValue,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeoutSeconds: pulumi.decodeOptionalInput(
        map['timeoutSeconds'],
        pulumi.decodeNumber,
      ),
    );
  }
}

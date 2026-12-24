// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorizer_jwt_configuration.dart';

/// {@template pulumi_apigatewayv2_authorizer_authorizer_args_doc}
/// The set of arguments for Authorizer.
/// {@endtemplate}
/// {@macro pulumi_apigatewayv2_authorizer_authorizer_args_doc}
class const AuthorizerArgs({
  /// API identifier.
  required final pulumi.Input<String> apiId,

  /// Required credentials as an IAM role for API Gateway to invoke the authorizer. Supported only for `REQUEST` authorizers.
  final pulumi.Input<String?>? authorizerCredentialsArn,

  /// Format of the payload sent to an HTTP API Lambda authorizer. Required for HTTP API Lambda authorizers. Valid values: `1.0`, `2.0`.
  final pulumi.Input<String?>? authorizerPayloadFormatVersion,

  /// Time to live (TTL) for cached authorizer results, in seconds. If it equals 0, authorization caching is disabled. If it is greater than 0, API Gateway caches authorizer responses. The maximum value is 3600, or 1 hour. Defaults to `300`. Supported only for HTTP API Lambda authorizers.
  final pulumi.Input<int?>? authorizerResultTtlInSeconds,

  /// Authorizer type. Valid values: `JWT`, `REQUEST`. Specify `REQUEST` for a Lambda function using incoming request parameters. For HTTP APIs, specify `JWT` to use JSON Web Tokens.
  required final pulumi.Input<String> authorizerType,

  /// Authorizer's URI. For `REQUEST` authorizers this must be a well-formed Lambda function URI, such as the `invokeArn` attribute of the `aws.lambda.Function` resource. Supported only for `REQUEST` authorizers. Must be between 1 and 2048 characters in length.
  final pulumi.Input<String?>? authorizerUri,

  /// Whether a Lambda authorizer returns a response in a simple format. If enabled, the Lambda authorizer can return a boolean value instead of an IAM policy. Supported only for HTTP APIs.
  final pulumi.Input<bool?>? enableSimpleResponses,

  /// Identity sources for which authorization is requested. For `REQUEST` authorizers the value is a list of one or more mapping expressions of the specified request parameters. For `JWT` authorizers the single entry specifies where to extract the JSON Web Token (JWT) from inbound requests.
  final pulumi.Input<List<String>?>? identitySources,

  /// Configuration of a JWT authorizer. Required for the `JWT` authorizer type. Supported only for HTTP APIs. See `jwtConfiguration` Block below.
  final pulumi.Input<AuthorizerJwtConfiguration?>? jwtConfiguration,

  /// Name of the authorizer. Must be between 1 and 128 characters in length.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiId': apiId,
      'authorizerCredentialsArn': ?authorizerCredentialsArn,
      'authorizerPayloadFormatVersion': ?authorizerPayloadFormatVersion,
      'authorizerResultTtlInSeconds': ?authorizerResultTtlInSeconds,
      'authorizerType': authorizerType,
      'authorizerUri': ?authorizerUri,
      'enableSimpleResponses': ?enableSimpleResponses,
      'identitySources': ?identitySources,
      'jwtConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AuthorizerJwtConfiguration,
            Map<String, dynamic>
          >(jwtConfiguration, (value) => value.toMap()),
      'name': ?name,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiId: pulumi.decodeInput(map['apiId'], pulumi.decodeString),
      authorizerCredentialsArn: pulumi.decodeOptionalInput(
        map['authorizerCredentialsArn'],
        pulumi.decodeString,
      ),
      authorizerPayloadFormatVersion: pulumi.decodeOptionalInput(
        map['authorizerPayloadFormatVersion'],
        pulumi.decodeString,
      ),
      authorizerResultTtlInSeconds: pulumi.decodeOptionalInput(
        map['authorizerResultTtlInSeconds'],
        pulumi.decodeInt,
      ),
      authorizerType: pulumi.decodeInput(
        map['authorizerType'],
        pulumi.decodeString,
      ),
      authorizerUri: pulumi.decodeOptionalInput(
        map['authorizerUri'],
        pulumi.decodeString,
      ),
      enableSimpleResponses: pulumi.decodeOptionalInput(
        map['enableSimpleResponses'],
        pulumi.decodeBool,
      ),
      identitySources: pulumi.decodeOptionalInput(
        map['identitySources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      jwtConfiguration: pulumi.decodeOptionalObjectInput(
        map['jwtConfiguration'],
        AuthorizerJwtConfiguration.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}

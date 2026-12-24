// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GraphQLApiAdditionalAuthenticationProviderLambdaAuthorizerConfig({
  /// Number of seconds a response should be cached for. The default is 5 minutes (300 seconds). The Lambda function can override this by returning a `ttlOverride` key in its response. A value of 0 disables caching of responses. Minimum value of 0. Maximum value of 3600.
  final pulumi.Input<int?>? authorizerResultTtlInSeconds,

  /// ARN of the Lambda function to be called for authorization. Note: This Lambda function must have a resource-based policy assigned to it, to allow `lambda:InvokeFunction` from service principal `appsync.amazonaws.com`.
  required final pulumi.Input<String> authorizerUri,

  /// Regular expression for validation of tokens before the Lambda function is called.
  final pulumi.Input<String?>? identityValidationExpression,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizerResultTtlInSeconds': ?authorizerResultTtlInSeconds,
      'authorizerUri': authorizerUri,
      'identityValidationExpression': ?identityValidationExpression,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizerResultTtlInSeconds: pulumi.decodeOptionalInput(
        map['authorizerResultTtlInSeconds'],
        pulumi.decodeInt,
      ),
      authorizerUri: pulumi.decodeInput(
        map['authorizerUri'],
        pulumi.decodeString,
      ),
      identityValidationExpression: pulumi.decodeOptionalInput(
        map['identityValidationExpression'],
        pulumi.decodeString,
      ),
    );
  }
}

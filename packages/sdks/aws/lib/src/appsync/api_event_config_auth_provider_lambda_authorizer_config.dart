// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApiEventConfigAuthProviderLambdaAuthorizerConfig({
  /// TTL in seconds for the authorization result cache.
  final pulumi.Input<int?>? authorizerResultTtlInSeconds,

  /// URI of the Lambda function for authorization.
  required final pulumi.Input<String> authorizerUri,

  /// Regular expression for identity validation.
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

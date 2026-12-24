// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAuthorizer.
class const GetAuthorizerResult({
  /// ARN of the API Gateway Authorizer.
  final String? arn,

  /// Credentials required for the authorizer.
  final String? authorizerCredentials,
  final String? authorizerId,

  /// TTL of cached authorizer results in seconds.
  final int? authorizerResultTtlInSeconds,

  /// Authorizer's URI.
  final String? authorizerUri,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Source of the identity in an incoming request.
  final String? identitySource,

  /// Validation expression for the incoming identity.
  final String? identityValidationExpression,

  /// Name of the authorizer.
  final String? name,

  /// List of the Amazon Cognito user pool ARNs.
  final List<String>? providerArns,
  final String? region,
  final String? restApiId,

  /// Type of the authorizer.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'authorizerCredentials': ?authorizerCredentials,
      'authorizerId': ?authorizerId,
      'authorizerResultTtlInSeconds': ?authorizerResultTtlInSeconds,
      'authorizerUri': ?authorizerUri,
      'id': ?id,
      'identitySource': ?identitySource,
      'identityValidationExpression': ?identityValidationExpression,
      'name': ?name,
      'providerArns': ?providerArns,
      'region': ?region,
      'restApiId': ?restApiId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      authorizerCredentials: pulumi.decodeOptional(
        map['authorizerCredentials'],
        pulumi.decodeString,
      ),
      authorizerId: pulumi.decodeOptional(
        map['authorizerId'],
        pulumi.decodeString,
      ),
      authorizerResultTtlInSeconds: pulumi.decodeOptional(
        map['authorizerResultTtlInSeconds'],
        pulumi.decodeInt,
      ),
      authorizerUri: pulumi.decodeOptional(
        map['authorizerUri'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identitySource: pulumi.decodeOptional(
        map['identitySource'],
        pulumi.decodeString,
      ),
      identityValidationExpression: pulumi.decodeOptional(
        map['identityValidationExpression'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      providerArns: pulumi.decodeOptional(
        map['providerArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      restApiId: pulumi.decodeOptional(map['restApiId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

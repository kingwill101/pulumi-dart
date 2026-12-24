// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_identity_pool_cognito_identity_provider.dart';

/// Result data returned by getIdentityPool.
class const GetIdentityPoolResult({
  /// Whether the classic / basic authentication flow is enabled.
  final bool? allowClassicFlow,

  /// Whether the identity pool supports unauthenticated logins or not.
  final bool? allowUnauthenticatedIdentities,

  /// ARN of the Pool.
  final String? arn,

  /// An array of Amazon Cognito Identity user pools and their client IDs.
  final List<GetIdentityPoolCognitoIdentityProvider>? cognitoIdentityProviders,

  /// The "domain" by which Cognito will refer to your users.
  final String? developerProviderName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? identityPoolName,

  /// Set of OpendID Connect provider ARNs.
  final List<String>? openidConnectProviderArns,
  final String? region,

  /// Array of ARNs of the SAML provider for your identity.
  final List<String>? samlProviderArns,

  /// Key-Value pairs mapping provider names to provider app IDs.
  final Map<String, String>? supportedLoginProviders,

  /// A map of tags to assigned to the Identity Pool.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowClassicFlow': ?allowClassicFlow,
      'allowUnauthenticatedIdentities': ?allowUnauthenticatedIdentities,
      'arn': ?arn,
      'cognitoIdentityProviders': ?switch (cognitoIdentityProviders) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetIdentityPoolCognitoIdentityProvider,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'developerProviderName': ?developerProviderName,
      'id': ?id,
      'identityPoolName': ?identityPoolName,
      'openidConnectProviderArns': ?openidConnectProviderArns,
      'region': ?region,
      'samlProviderArns': ?samlProviderArns,
      'supportedLoginProviders': ?supportedLoginProviders,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowClassicFlow: pulumi.decodeOptional(
        map['allowClassicFlow'],
        pulumi.decodeBool,
      ),
      allowUnauthenticatedIdentities: pulumi.decodeOptional(
        map['allowUnauthenticatedIdentities'],
        pulumi.decodeBool,
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      cognitoIdentityProviders: pulumi.decodeOptional(
        map['cognitoIdentityProviders'],
        (value) => pulumi.decodeObjectList(
          value,
          GetIdentityPoolCognitoIdentityProvider.fromMap,
        ),
      ),
      developerProviderName: pulumi.decodeOptional(
        map['developerProviderName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identityPoolName: pulumi.decodeOptional(
        map['identityPoolName'],
        pulumi.decodeString,
      ),
      openidConnectProviderArns: pulumi.decodeOptional(
        map['openidConnectProviderArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      samlProviderArns: pulumi.decodeOptional(
        map['samlProviderArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportedLoginProviders: pulumi.decodeOptional(
        map['supportedLoginProviders'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

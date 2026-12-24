// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_pool_cognito_identity_provider.dart';

/// Input properties used for looking up and filtering IdentityPool resources.
class const IdentityPoolState({
  /// Enables or disables the classic / basic authentication flow. Default is `false`.
  final pulumi.Input<bool?>? allowClassicFlow,

  /// Whether the identity pool supports unauthenticated logins or not.
  final pulumi.Input<bool?>? allowUnauthenticatedIdentities,

  /// The ARN of the identity pool.
  final pulumi.Input<String?>? arn,

  /// An array of Amazon Cognito Identity user pools and their client IDs.
  final pulumi.Input<List<IdentityPoolCognitoIdentityProvider>?>?
  cognitoIdentityProviders,

  /// The "domain" by which Cognito will refer to your users. This name acts as a placeholder that allows your
  /// backend and the Cognito service to communicate about the developer provider.
  final pulumi.Input<String?>? developerProviderName,

  /// The Cognito Identity Pool name.
  final pulumi.Input<String?>? identityPoolName,

  /// Set of OpendID Connect provider ARNs.
  final pulumi.Input<List<String>?>? openidConnectProviderArns,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// An array of ARNs of the SAML provider for your identity.
  final pulumi.Input<List<String>?>? samlProviderArns,

  /// Key-Value pairs mapping provider names to provider app IDs.
  final pulumi.Input<Map<String, String>?>? supportedLoginProviders,

  /// A map of tags to assign to the Identity Pool. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowClassicFlow': ?allowClassicFlow,
      'allowUnauthenticatedIdentities': ?allowUnauthenticatedIdentities,
      'arn': ?arn,
      'cognitoIdentityProviders':
          ?pulumi.Input.mapOptionalInputValue<
            List<IdentityPoolCognitoIdentityProvider>,
            List<Map<String, dynamic>>
          >(
            cognitoIdentityProviders,
            (value) =>
                pulumi.Input.encodeList<
                  IdentityPoolCognitoIdentityProvider,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'developerProviderName': ?developerProviderName,
      'identityPoolName': ?identityPoolName,
      'openidConnectProviderArns': ?openidConnectProviderArns,
      'region': ?region,
      'samlProviderArns': ?samlProviderArns,
      'supportedLoginProviders': ?supportedLoginProviders,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowClassicFlow: pulumi.decodeOptionalInput(
        map['allowClassicFlow'],
        pulumi.decodeBool,
      ),
      allowUnauthenticatedIdentities: pulumi.decodeOptionalInput(
        map['allowUnauthenticatedIdentities'],
        pulumi.decodeBool,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      cognitoIdentityProviders: pulumi.decodeOptionalInput(
        map['cognitoIdentityProviders'],
        (value) => pulumi.decodeObjectList(
          value,
          IdentityPoolCognitoIdentityProvider.fromMap,
        ),
      ),
      developerProviderName: pulumi.decodeOptionalInput(
        map['developerProviderName'],
        pulumi.decodeString,
      ),
      identityPoolName: pulumi.decodeOptionalInput(
        map['identityPoolName'],
        pulumi.decodeString,
      ),
      openidConnectProviderArns: pulumi.decodeOptionalInput(
        map['openidConnectProviderArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      samlProviderArns: pulumi.decodeOptionalInput(
        map['samlProviderArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportedLoginProviders: pulumi.decodeOptionalInput(
        map['supportedLoginProviders'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

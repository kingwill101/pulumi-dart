// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_user_pool_client_analytics_configuration.dart';
import 'get_user_pool_client_refresh_token_rotation.dart';
import 'get_user_pool_client_token_validity_unit.dart';

/// Result data returned by getUserPoolClient.
class const GetUserPoolClientResult({
  /// (Optional) Time limit, between 5 minutes and 1 day, after which the access token is no longer valid and cannot be used. This value will be overridden if you have entered a value in `tokenValidityUnits`.
  final int? accessTokenValidity,

  /// (Optional) List of allowed OAuth flows (code, implicit, client_credentials).
  final List<String>? allowedOauthFlows,

  /// (Optional) Whether the client is allowed to follow the OAuth protocol when interacting with Cognito user pools.
  final bool? allowedOauthFlowsUserPoolClient,

  /// (Optional) List of allowed OAuth scopes (phone, email, openid, profile, and aws.cognito.signin.user.admin).
  final List<String>? allowedOauthScopes,

  /// (Optional) Configuration block for AWS End User Messaging analytics for collecting metrics for this user pool. Detailed below.
  final List<GetUserPoolClientAnalyticsConfiguration>? analyticsConfigurations,

  /// (Optional) List of allowed callback URLs for the identity providers.
  final List<String>? callbackUrls,
  final String? clientId,

  /// Client secret of the user pool client.
  final String? clientSecret,

  /// (Optional) Default redirect URI. Must be in the list of callback URLs.
  final String? defaultRedirectUri,
  final bool? enablePropagateAdditionalUserContextData,

  /// (Optional) Enables or disables token revocation.
  final bool? enableTokenRevocation,

  /// (Optional) List of authentication flows (ADMIN_NO_SRP_AUTH, CUSTOM_AUTH_FLOW_ONLY, USER_PASSWORD_AUTH, ALLOW_ADMIN_USER_PASSWORD_AUTH, ALLOW_CUSTOM_AUTH, ALLOW_USER_PASSWORD_AUTH, ALLOW_USER_SRP_AUTH, ALLOW_REFRESH_TOKEN_AUTH).
  final List<String>? explicitAuthFlows,

  /// (Optional) Should an application secret be generated.
  final bool? generateSecret,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// (Optional) Time limit, between 5 minutes and 1 day, after which the ID token is no longer valid and cannot be used. This value will be overridden if you have entered a value in `tokenValidityUnits`.
  final int? idTokenValidity,

  /// (Optional) List of allowed logout URLs for the identity providers.
  final List<String>? logoutUrls,
  final String? name,

  /// (Optional) Choose which errors and responses are returned by Cognito APIs during authentication, account confirmation, and password recovery when the user does not exist in the user pool. When set to `ENABLED` and the user does not exist, authentication returns an error indicating either the username or password was incorrect, and account confirmation and password recovery return a response indicating a code was sent to a simulated destination. When set to `LEGACY`, those APIs will return a `UserNotFoundException` exception if the user does not exist in the user pool.
  final String? preventUserExistenceErrors,

  /// (Optional) List of user pool attributes the application client can read from.
  final List<String>? readAttributes,

  /// (Optional) A block that specifies the configuration of refresh token rotation. Detailed below.
  final List<GetUserPoolClientRefreshTokenRotation>? refreshTokenRotations,

  /// (Optional) Time limit in days refresh tokens are valid for.
  final int? refreshTokenValidity,
  final String? region,

  /// (Optional) List of provider names for the identity providers that are supported on this client. Uses the `providerName` attribute of `aws.cognito.IdentityProvider` resource(s), or the equivalent string(s).
  final List<String>? supportedIdentityProviders,

  /// (Optional) Configuration block for units in which the validity times are represented in. Detailed below.
  final List<GetUserPoolClientTokenValidityUnit>? tokenValidityUnits,
  final String? userPoolId,

  /// (Optional) List of user pool attributes the application client can write to.
  final List<String>? writeAttributes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessTokenValidity': ?accessTokenValidity,
      'allowedOauthFlows': ?allowedOauthFlows,
      'allowedOauthFlowsUserPoolClient': ?allowedOauthFlowsUserPoolClient,
      'allowedOauthScopes': ?allowedOauthScopes,
      'analyticsConfigurations': ?switch (analyticsConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetUserPoolClientAnalyticsConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'callbackUrls': ?callbackUrls,
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'defaultRedirectUri': ?defaultRedirectUri,
      'enablePropagateAdditionalUserContextData':
          ?enablePropagateAdditionalUserContextData,
      'enableTokenRevocation': ?enableTokenRevocation,
      'explicitAuthFlows': ?explicitAuthFlows,
      'generateSecret': ?generateSecret,
      'id': ?id,
      'idTokenValidity': ?idTokenValidity,
      'logoutUrls': ?logoutUrls,
      'name': ?name,
      'preventUserExistenceErrors': ?preventUserExistenceErrors,
      'readAttributes': ?readAttributes,
      'refreshTokenRotations': ?switch (refreshTokenRotations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetUserPoolClientRefreshTokenRotation,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'refreshTokenValidity': ?refreshTokenValidity,
      'region': ?region,
      'supportedIdentityProviders': ?supportedIdentityProviders,
      'tokenValidityUnits': ?switch (tokenValidityUnits) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetUserPoolClientTokenValidityUnit,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'userPoolId': ?userPoolId,
      'writeAttributes': ?writeAttributes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessTokenValidity: pulumi.decodeOptional(
        map['accessTokenValidity'],
        pulumi.decodeInt,
      ),
      allowedOauthFlows: pulumi.decodeOptional(
        map['allowedOauthFlows'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedOauthFlowsUserPoolClient: pulumi.decodeOptional(
        map['allowedOauthFlowsUserPoolClient'],
        pulumi.decodeBool,
      ),
      allowedOauthScopes: pulumi.decodeOptional(
        map['allowedOauthScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      analyticsConfigurations: pulumi.decodeOptional(
        map['analyticsConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetUserPoolClientAnalyticsConfiguration.fromMap,
        ),
      ),
      callbackUrls: pulumi.decodeOptional(
        map['callbackUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clientId: pulumi.decodeOptional(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeOptional(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      defaultRedirectUri: pulumi.decodeOptional(
        map['defaultRedirectUri'],
        pulumi.decodeString,
      ),
      enablePropagateAdditionalUserContextData: pulumi.decodeOptional(
        map['enablePropagateAdditionalUserContextData'],
        pulumi.decodeBool,
      ),
      enableTokenRevocation: pulumi.decodeOptional(
        map['enableTokenRevocation'],
        pulumi.decodeBool,
      ),
      explicitAuthFlows: pulumi.decodeOptional(
        map['explicitAuthFlows'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      generateSecret: pulumi.decodeOptional(
        map['generateSecret'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      idTokenValidity: pulumi.decodeOptional(
        map['idTokenValidity'],
        pulumi.decodeInt,
      ),
      logoutUrls: pulumi.decodeOptional(
        map['logoutUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      preventUserExistenceErrors: pulumi.decodeOptional(
        map['preventUserExistenceErrors'],
        pulumi.decodeString,
      ),
      readAttributes: pulumi.decodeOptional(
        map['readAttributes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      refreshTokenRotations: pulumi.decodeOptional(
        map['refreshTokenRotations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetUserPoolClientRefreshTokenRotation.fromMap,
        ),
      ),
      refreshTokenValidity: pulumi.decodeOptional(
        map['refreshTokenValidity'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      supportedIdentityProviders: pulumi.decodeOptional(
        map['supportedIdentityProviders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tokenValidityUnits: pulumi.decodeOptional(
        map['tokenValidityUnits'],
        (value) => pulumi.decodeObjectList(
          value,
          GetUserPoolClientTokenValidityUnit.fromMap,
        ),
      ),
      userPoolId: pulumi.decodeOptional(map['userPoolId'], pulumi.decodeString),
      writeAttributes: pulumi.decodeOptional(
        map['writeAttributes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

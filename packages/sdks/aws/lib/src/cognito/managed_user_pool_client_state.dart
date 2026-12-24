// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_user_pool_client_analytics_configuration.dart';
import 'managed_user_pool_client_refresh_token_rotation.dart';
import 'managed_user_pool_client_token_validity_units.dart';

/// Input properties used for looking up and filtering ManagedUserPoolClient resources.
class const ManagedUserPoolClientState({
  /// Time limit, between 5 minutes and 1 day, after which the access token is no longer valid and cannot be used. By default, the unit is hours. The unit can be overridden by a value in `token_validity_units.access_token`.
  final pulumi.Input<int?>? accessTokenValidity,

  /// List of allowed OAuth flows, including `code`, `implicit`, and `clientCredentials`. `allowedOauthFlowsUserPoolClient` must be set to `true` before you can configure this option.
  final pulumi.Input<List<String>?>? allowedOauthFlows,

  /// Whether the client is allowed to use OAuth 2.0 features. `allowedOauthFlowsUserPoolClient` must be set to `true` before you can configure the following arguments: `callbackUrls`, `logoutUrls`, `allowedOauthScopes` and `allowedOauthFlows`.
  final pulumi.Input<bool?>? allowedOauthFlowsUserPoolClient,

  /// List of allowed OAuth scopes, including `phone`, `email`, `openid`, `profile`, and `aws.cognito.signin.user.admin`. `allowedOauthFlowsUserPoolClient` must be set to `true` before you can configure this option.
  final pulumi.Input<List<String>?>? allowedOauthScopes,

  /// Configuration block for AWS End User Messaging analytics that collects metrics for this user pool. See details below.
  final pulumi.Input<ManagedUserPoolClientAnalyticsConfiguration?>?
  analyticsConfiguration,

  /// Duration, in minutes, of the session token created by Amazon Cognito for each API request in an authentication flow. The session token must be responded to by the native user of the user pool before it expires. Valid values for `authSessionValidity` are between `3` and `15`, with a default value of `3`.
  final pulumi.Input<int?>? authSessionValidity,

  /// List of allowed callback URLs for the identity providers. `allowedOauthFlowsUserPoolClient` must be set to `true` before you can configure this option.
  final pulumi.Input<List<String>?>? callbackUrls,

  /// Client secret of the user pool client.
  final pulumi.Input<String?>? clientSecret,

  /// Default redirect URI and must be included in the list of callback URLs.
  final pulumi.Input<String?>? defaultRedirectUri,

  /// Enables the propagation of additional user context data.
  final pulumi.Input<bool?>? enablePropagateAdditionalUserContextData,

  /// Enables or disables token revocation.
  final pulumi.Input<bool?>? enableTokenRevocation,

  /// List of authentication flows. The available options include ADMIN_NO_SRP_AUTH, CUSTOM_AUTH_FLOW_ONLY, USER_PASSWORD_AUTH, ALLOW_ADMIN_USER_PASSWORD_AUTH, ALLOW_CUSTOM_AUTH, ALLOW_USER_PASSWORD_AUTH, ALLOW_USER_SRP_AUTH, and ALLOW_REFRESH_TOKEN_AUTH.
  final pulumi.Input<List<String>?>? explicitAuthFlows,

  /// Time limit, between 5 minutes and 1 day, after which the ID token is no longer valid and cannot be used. By default, the unit is hours. The unit can be overridden by a value in `token_validity_units.id_token`.
  final pulumi.Input<int?>? idTokenValidity,

  /// List of allowed logout URLs for the identity providers. `allowedOauthFlowsUserPoolClient` must be set to `true` before you can configure this option.
  final pulumi.Input<List<String>?>? logoutUrls,

  /// Name of the user pool client.
  final pulumi.Input<String?>? name,

  /// Regular expression that matches the name of the existing User Pool Client to be managed. It must only match one User Pool Client.
  final pulumi.Input<String?>? namePattern,

  /// String that matches the beginning of the name of the  existing User Pool Client to be managed. It must match only one User Pool Client.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? namePrefix,

  /// Setting determines the errors and responses returned by Cognito APIs when a user does not exist in the user pool during authentication, account confirmation, and password recovery.
  final pulumi.Input<String?>? preventUserExistenceErrors,

  /// List of user pool attributes that the application client can read from.
  final pulumi.Input<List<String>?>? readAttributes,

  /// A block that specifies the configuration of refresh token rotation. Detailed below.
  final pulumi.Input<ManagedUserPoolClientRefreshTokenRotation?>?
  refreshTokenRotation,

  /// Time limit, between 60 minutes and 10 years, after which the refresh token is no longer valid and cannot be used. By default, the unit is days. The unit can be overridden by a value in `token_validity_units.refresh_token`.
  final pulumi.Input<int?>? refreshTokenValidity,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// List of provider names for the identity providers that are supported on this client. It uses the `providerName` attribute of the `aws.cognito.IdentityProvider` resource(s), or the equivalent string(s).
  final pulumi.Input<List<String>?>? supportedIdentityProviders,

  /// Configuration block for representing the validity times in units. See details below. Detailed below.
  final pulumi.Input<ManagedUserPoolClientTokenValidityUnits?>?
  tokenValidityUnits,

  /// User pool that the client belongs to.
  final pulumi.Input<String?>? userPoolId,

  /// List of user pool attributes that the application client can write to.
  final pulumi.Input<List<String>?>? writeAttributes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessTokenValidity': ?accessTokenValidity,
      'allowedOauthFlows': ?allowedOauthFlows,
      'allowedOauthFlowsUserPoolClient': ?allowedOauthFlowsUserPoolClient,
      'allowedOauthScopes': ?allowedOauthScopes,
      'analyticsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedUserPoolClientAnalyticsConfiguration,
            Map<String, dynamic>
          >(analyticsConfiguration, (value) => value.toMap()),
      'authSessionValidity': ?authSessionValidity,
      'callbackUrls': ?callbackUrls,
      'clientSecret': ?clientSecret,
      'defaultRedirectUri': ?defaultRedirectUri,
      'enablePropagateAdditionalUserContextData':
          ?enablePropagateAdditionalUserContextData,
      'enableTokenRevocation': ?enableTokenRevocation,
      'explicitAuthFlows': ?explicitAuthFlows,
      'idTokenValidity': ?idTokenValidity,
      'logoutUrls': ?logoutUrls,
      'name': ?name,
      'namePattern': ?namePattern,
      'namePrefix': ?namePrefix,
      'preventUserExistenceErrors': ?preventUserExistenceErrors,
      'readAttributes': ?readAttributes,
      'refreshTokenRotation':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedUserPoolClientRefreshTokenRotation,
            Map<String, dynamic>
          >(refreshTokenRotation, (value) => value.toMap()),
      'refreshTokenValidity': ?refreshTokenValidity,
      'region': ?region,
      'supportedIdentityProviders': ?supportedIdentityProviders,
      'tokenValidityUnits':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedUserPoolClientTokenValidityUnits,
            Map<String, dynamic>
          >(tokenValidityUnits, (value) => value.toMap()),
      'userPoolId': ?userPoolId,
      'writeAttributes': ?writeAttributes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessTokenValidity: pulumi.decodeOptionalInput(
        map['accessTokenValidity'],
        pulumi.decodeInt,
      ),
      allowedOauthFlows: pulumi.decodeOptionalInput(
        map['allowedOauthFlows'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedOauthFlowsUserPoolClient: pulumi.decodeOptionalInput(
        map['allowedOauthFlowsUserPoolClient'],
        pulumi.decodeBool,
      ),
      allowedOauthScopes: pulumi.decodeOptionalInput(
        map['allowedOauthScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      analyticsConfiguration: pulumi.decodeOptionalObjectInput(
        map['analyticsConfiguration'],
        ManagedUserPoolClientAnalyticsConfiguration.fromMap,
      ),
      authSessionValidity: pulumi.decodeOptionalInput(
        map['authSessionValidity'],
        pulumi.decodeInt,
      ),
      callbackUrls: pulumi.decodeOptionalInput(
        map['callbackUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      defaultRedirectUri: pulumi.decodeOptionalInput(
        map['defaultRedirectUri'],
        pulumi.decodeString,
      ),
      enablePropagateAdditionalUserContextData: pulumi.decodeOptionalInput(
        map['enablePropagateAdditionalUserContextData'],
        pulumi.decodeBool,
      ),
      enableTokenRevocation: pulumi.decodeOptionalInput(
        map['enableTokenRevocation'],
        pulumi.decodeBool,
      ),
      explicitAuthFlows: pulumi.decodeOptionalInput(
        map['explicitAuthFlows'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      idTokenValidity: pulumi.decodeOptionalInput(
        map['idTokenValidity'],
        pulumi.decodeInt,
      ),
      logoutUrls: pulumi.decodeOptionalInput(
        map['logoutUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namePattern: pulumi.decodeOptionalInput(
        map['namePattern'],
        pulumi.decodeString,
      ),
      namePrefix: pulumi.decodeOptionalInput(
        map['namePrefix'],
        pulumi.decodeString,
      ),
      preventUserExistenceErrors: pulumi.decodeOptionalInput(
        map['preventUserExistenceErrors'],
        pulumi.decodeString,
      ),
      readAttributes: pulumi.decodeOptionalInput(
        map['readAttributes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      refreshTokenRotation: pulumi.decodeOptionalObjectInput(
        map['refreshTokenRotation'],
        ManagedUserPoolClientRefreshTokenRotation.fromMap,
      ),
      refreshTokenValidity: pulumi.decodeOptionalInput(
        map['refreshTokenValidity'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      supportedIdentityProviders: pulumi.decodeOptionalInput(
        map['supportedIdentityProviders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tokenValidityUnits: pulumi.decodeOptionalObjectInput(
        map['tokenValidityUnits'],
        ManagedUserPoolClientTokenValidityUnits.fromMap,
      ),
      userPoolId: pulumi.decodeOptionalInput(
        map['userPoolId'],
        pulumi.decodeString,
      ),
      writeAttributes: pulumi.decodeOptionalInput(
        map['writeAttributes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

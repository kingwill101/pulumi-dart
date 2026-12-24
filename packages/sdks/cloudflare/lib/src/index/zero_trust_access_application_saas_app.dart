// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_access_application_saas_app_custom_attribute.dart';
import 'zero_trust_access_application_saas_app_custom_claim.dart';
import 'zero_trust_access_application_saas_app_hybrid_and_implicit_options.dart';
import 'zero_trust_access_application_saas_app_refresh_token_options.dart';

class const ZeroTrustAccessApplicationSaasApp({
  /// The lifetime of the OIDC Access Token after creation. Valid units are m,h. Must be greater than or equal to 1m and less than or equal to 24h.
  final pulumi.Input<String?>? accessTokenLifetime,

  /// If client secret should be required on the token endpoint when authorization*code*with_pkce grant is used.
  final pulumi.Input<bool?>? allowPkceWithoutClientSecret,

  /// The URL where this applications tile redirects users
  final pulumi.Input<String?>? appLauncherUrl,

  /// Optional identifier indicating the authentication protocol used for the saas app. Required for OIDC. Default if unset is "saml"
  /// Available values: "saml", "oidc".
  final pulumi.Input<String?>? authType,

  /// The application client id
  final pulumi.Input<String?>? clientId,

  /// The application client secret, only returned on POST request.
  final pulumi.Input<String?>? clientSecret,

  /// The service provider's endpoint that is responsible for receiving and parsing a SAML assertion.
  final pulumi.Input<String?>? consumerServiceUrl,
  final pulumi.Input<List<ZeroTrustAccessApplicationSaasAppCustomAttribute>?>?
  customAttributes,
  final pulumi.Input<List<ZeroTrustAccessApplicationSaasAppCustomClaim>?>?
  customClaims,

  /// The URL that the user will be redirected to after a successful login for IDP initiated logins.
  final pulumi.Input<String?>? defaultRelayState,

  /// The OIDC flows supported by this application
  final pulumi.Input<List<String>?>? grantTypes,

  /// A regex to filter Cloudflare groups returned in ID token and userinfo endpoint
  final pulumi.Input<String?>? groupFilterRegex,
  final pulumi.Input<
    ZeroTrustAccessApplicationSaasAppHybridAndImplicitOptions?
  >?
  hybridAndImplicitOptions,

  /// The unique identifier for your SaaS application.
  final pulumi.Input<String?>? idpEntityId,

  /// The format of the name identifier sent to the SaaS application.
  /// Available values: "id", "email".
  final pulumi.Input<String?>? nameIdFormat,

  /// A [JSONata](https://jsonata.org/) expression that transforms an application's user identities into a NameID value for its SAML assertion. This expression should evaluate to a singular string. The output of this expression can override the `nameIdFormat` setting.
  final pulumi.Input<String?>? nameIdTransformJsonata,

  /// The Access public certificate that will be used to verify your identity.
  final pulumi.Input<String?>? publicKey,

  /// The permitted URL's for Cloudflare to return Authorization codes and Access/ID tokens
  final pulumi.Input<List<String>?>? redirectUris,
  final pulumi.Input<ZeroTrustAccessApplicationSaasAppRefreshTokenOptions?>?
  refreshTokenOptions,

  /// A [JSONata](https://jsonata.org/) expression that transforms an application's user identities into attribute assertions in the SAML response. The expression can transform id, email, name, and groups values. It can also transform fields listed in the saml*attributes or oidc*fields of the identity provider used to authenticate. The output of this expression must be a JSON object.
  final pulumi.Input<String?>? samlAttributeTransformJsonata,

  /// Define the user information shared with access, "offlineAccess" scope will be automatically enabled if refresh tokens are enabled
  final pulumi.Input<List<String>?>? scopes,

  /// A globally unique name for an identity or service provider.
  final pulumi.Input<String?>? spEntityId,

  /// The endpoint where your SaaS application will send login requests.
  final pulumi.Input<String?>? ssoEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessTokenLifetime': ?accessTokenLifetime,
      'allowPkceWithoutClientSecret': ?allowPkceWithoutClientSecret,
      'appLauncherUrl': ?appLauncherUrl,
      'authType': ?authType,
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'consumerServiceUrl': ?consumerServiceUrl,
      'customAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustAccessApplicationSaasAppCustomAttribute>,
            List<Map<String, dynamic>>
          >(
            customAttributes,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustAccessApplicationSaasAppCustomAttribute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'customClaims':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustAccessApplicationSaasAppCustomClaim>,
            List<Map<String, dynamic>>
          >(
            customClaims,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustAccessApplicationSaasAppCustomClaim,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultRelayState': ?defaultRelayState,
      'grantTypes': ?grantTypes,
      'groupFilterRegex': ?groupFilterRegex,
      'hybridAndImplicitOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationSaasAppHybridAndImplicitOptions,
            Map<String, dynamic>
          >(hybridAndImplicitOptions, (value) => value.toMap()),
      'idpEntityId': ?idpEntityId,
      'nameIdFormat': ?nameIdFormat,
      'nameIdTransformJsonata': ?nameIdTransformJsonata,
      'publicKey': ?publicKey,
      'redirectUris': ?redirectUris,
      'refreshTokenOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationSaasAppRefreshTokenOptions,
            Map<String, dynamic>
          >(refreshTokenOptions, (value) => value.toMap()),
      'samlAttributeTransformJsonata': ?samlAttributeTransformJsonata,
      'scopes': ?scopes,
      'spEntityId': ?spEntityId,
      'ssoEndpoint': ?ssoEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessTokenLifetime: pulumi.decodeOptionalInput(
        map['accessTokenLifetime'],
        pulumi.decodeString,
      ),
      allowPkceWithoutClientSecret: pulumi.decodeOptionalInput(
        map['allowPkceWithoutClientSecret'],
        pulumi.decodeBool,
      ),
      appLauncherUrl: pulumi.decodeOptionalInput(
        map['appLauncherUrl'],
        pulumi.decodeString,
      ),
      authType: pulumi.decodeOptionalInput(
        map['authType'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      consumerServiceUrl: pulumi.decodeOptionalInput(
        map['consumerServiceUrl'],
        pulumi.decodeString,
      ),
      customAttributes: pulumi.decodeOptionalInput(
        map['customAttributes'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustAccessApplicationSaasAppCustomAttribute.fromMap,
        ),
      ),
      customClaims: pulumi.decodeOptionalInput(
        map['customClaims'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustAccessApplicationSaasAppCustomClaim.fromMap,
        ),
      ),
      defaultRelayState: pulumi.decodeOptionalInput(
        map['defaultRelayState'],
        pulumi.decodeString,
      ),
      grantTypes: pulumi.decodeOptionalInput(
        map['grantTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      groupFilterRegex: pulumi.decodeOptionalInput(
        map['groupFilterRegex'],
        pulumi.decodeString,
      ),
      hybridAndImplicitOptions: pulumi.decodeOptionalObjectInput(
        map['hybridAndImplicitOptions'],
        ZeroTrustAccessApplicationSaasAppHybridAndImplicitOptions.fromMap,
      ),
      idpEntityId: pulumi.decodeOptionalInput(
        map['idpEntityId'],
        pulumi.decodeString,
      ),
      nameIdFormat: pulumi.decodeOptionalInput(
        map['nameIdFormat'],
        pulumi.decodeString,
      ),
      nameIdTransformJsonata: pulumi.decodeOptionalInput(
        map['nameIdTransformJsonata'],
        pulumi.decodeString,
      ),
      publicKey: pulumi.decodeOptionalInput(
        map['publicKey'],
        pulumi.decodeString,
      ),
      redirectUris: pulumi.decodeOptionalInput(
        map['redirectUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      refreshTokenOptions: pulumi.decodeOptionalObjectInput(
        map['refreshTokenOptions'],
        ZeroTrustAccessApplicationSaasAppRefreshTokenOptions.fromMap,
      ),
      samlAttributeTransformJsonata: pulumi.decodeOptionalInput(
        map['samlAttributeTransformJsonata'],
        pulumi.decodeString,
      ),
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      spEntityId: pulumi.decodeOptionalInput(
        map['spEntityId'],
        pulumi.decodeString,
      ),
      ssoEndpoint: pulumi.decodeOptionalInput(
        map['ssoEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}

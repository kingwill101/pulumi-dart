// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_applications_result_saas_app_custom_attribute.dart';
import 'get_zero_trust_access_applications_result_saas_app_custom_claim.dart';
import 'get_zero_trust_access_applications_result_saas_app_hybrid_and_implicit_options.dart';
import 'get_zero_trust_access_applications_result_saas_app_refresh_token_options.dart';

class const GetZeroTrustAccessApplicationsResultSaasApp({
  /// The lifetime of the OIDC Access Token after creation. Valid units are m,h. Must be greater than or equal to 1m and less than or equal to 24h.
  required final pulumi.Input<String> accessTokenLifetime,

  /// If client secret should be required on the token endpoint when authorization*code*with_pkce grant is used.
  required final pulumi.Input<bool> allowPkceWithoutClientSecret,

  /// The URL where this applications tile redirects users
  required final pulumi.Input<String> appLauncherUrl,

  /// Optional identifier indicating the authentication protocol used for the saas app. Required for OIDC. Default if unset is "saml"
  /// Available values: "saml", "oidc".
  required final pulumi.Input<String> authType,

  /// The application client id
  required final pulumi.Input<String> clientId,

  /// The application client secret, only returned on POST request.
  required final pulumi.Input<String> clientSecret,

  /// The service provider's endpoint that is responsible for receiving and parsing a SAML assertion.
  required final pulumi.Input<String> consumerServiceUrl,
  required final pulumi.Input<
    List<GetZeroTrustAccessApplicationsResultSaasAppCustomAttribute>
  >
  customAttributes,
  required final pulumi.Input<
    List<GetZeroTrustAccessApplicationsResultSaasAppCustomClaim>
  >
  customClaims,

  /// The URL that the user will be redirected to after a successful login for IDP initiated logins.
  required final pulumi.Input<String> defaultRelayState,

  /// The OIDC flows supported by this application
  required final pulumi.Input<List<String>> grantTypes,

  /// A regex to filter Cloudflare groups returned in ID token and userinfo endpoint
  required final pulumi.Input<String> groupFilterRegex,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultSaasAppHybridAndImplicitOptions
  >
  hybridAndImplicitOptions,

  /// The unique identifier for your SaaS application.
  required final pulumi.Input<String> idpEntityId,

  /// The format of the name identifier sent to the SaaS application.
  /// Available values: "id", "email".
  required final pulumi.Input<String> nameIdFormat,

  /// A [JSONata](https://jsonata.org/) expression that transforms an application's user identities into a NameID value for its SAML assertion. This expression should evaluate to a singular string. The output of this expression can override the `nameIdFormat` setting.
  required final pulumi.Input<String> nameIdTransformJsonata,

  /// The Access public certificate that will be used to verify your identity.
  required final pulumi.Input<String> publicKey,

  /// The permitted URL's for Cloudflare to return Authorization codes and Access/ID tokens
  required final pulumi.Input<List<String>> redirectUris,
  required final pulumi.Input<
    GetZeroTrustAccessApplicationsResultSaasAppRefreshTokenOptions
  >
  refreshTokenOptions,

  /// A [JSONata](https://jsonata.org/) expression that transforms an application's user identities into attribute assertions in the SAML response. The expression can transform id, email, name, and groups values. It can also transform fields listed in the saml*attributes or oidc*fields of the identity provider used to authenticate. The output of this expression must be a JSON object.
  required final pulumi.Input<String> samlAttributeTransformJsonata,

  /// Define the user information shared with access, "offlineAccess" scope will be automatically enabled if refresh tokens are enabled
  required final pulumi.Input<List<String>> scopes,

  /// A globally unique name for an identity or service provider.
  required final pulumi.Input<String> spEntityId,

  /// The endpoint where your SaaS application will send login requests.
  required final pulumi.Input<String> ssoEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessTokenLifetime': accessTokenLifetime,
      'allowPkceWithoutClientSecret': allowPkceWithoutClientSecret,
      'appLauncherUrl': appLauncherUrl,
      'authType': authType,
      'clientId': clientId,
      'clientSecret': clientSecret,
      'consumerServiceUrl': consumerServiceUrl,
      'customAttributes':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustAccessApplicationsResultSaasAppCustomAttribute>,
            List<Map<String, dynamic>>
          >(
            customAttributes,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustAccessApplicationsResultSaasAppCustomAttribute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'customClaims':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustAccessApplicationsResultSaasAppCustomClaim>,
            List<Map<String, dynamic>>
          >(
            customClaims,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustAccessApplicationsResultSaasAppCustomClaim,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultRelayState': defaultRelayState,
      'grantTypes': grantTypes,
      'groupFilterRegex': groupFilterRegex,
      'hybridAndImplicitOptions':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultSaasAppHybridAndImplicitOptions,
            Map<String, dynamic>
          >(hybridAndImplicitOptions, (value) => value.toMap()),
      'idpEntityId': idpEntityId,
      'nameIdFormat': nameIdFormat,
      'nameIdTransformJsonata': nameIdTransformJsonata,
      'publicKey': publicKey,
      'redirectUris': redirectUris,
      'refreshTokenOptions':
          pulumi.Input.mapInputValue<
            GetZeroTrustAccessApplicationsResultSaasAppRefreshTokenOptions,
            Map<String, dynamic>
          >(refreshTokenOptions, (value) => value.toMap()),
      'samlAttributeTransformJsonata': samlAttributeTransformJsonata,
      'scopes': scopes,
      'spEntityId': spEntityId,
      'ssoEndpoint': ssoEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessTokenLifetime: pulumi.decodeInput(
        map['accessTokenLifetime'],
        pulumi.decodeString,
      ),
      allowPkceWithoutClientSecret: pulumi.decodeInput(
        map['allowPkceWithoutClientSecret'],
        pulumi.decodeBool,
      ),
      appLauncherUrl: pulumi.decodeInput(
        map['appLauncherUrl'],
        pulumi.decodeString,
      ),
      authType: pulumi.decodeInput(map['authType'], pulumi.decodeString),
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      consumerServiceUrl: pulumi.decodeInput(
        map['consumerServiceUrl'],
        pulumi.decodeString,
      ),
      customAttributes: pulumi.decodeInput(
        map['customAttributes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessApplicationsResultSaasAppCustomAttribute.fromMap,
        ),
      ),
      customClaims: pulumi.decodeInput(
        map['customClaims'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessApplicationsResultSaasAppCustomClaim.fromMap,
        ),
      ),
      defaultRelayState: pulumi.decodeInput(
        map['defaultRelayState'],
        pulumi.decodeString,
      ),
      grantTypes: pulumi.decodeInput(
        map['grantTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      groupFilterRegex: pulumi.decodeInput(
        map['groupFilterRegex'],
        pulumi.decodeString,
      ),
      hybridAndImplicitOptions: pulumi.decodeObjectInput(
        map['hybridAndImplicitOptions'],
        GetZeroTrustAccessApplicationsResultSaasAppHybridAndImplicitOptions
            .fromMap,
      ),
      idpEntityId: pulumi.decodeInput(map['idpEntityId'], pulumi.decodeString),
      nameIdFormat: pulumi.decodeInput(
        map['nameIdFormat'],
        pulumi.decodeString,
      ),
      nameIdTransformJsonata: pulumi.decodeInput(
        map['nameIdTransformJsonata'],
        pulumi.decodeString,
      ),
      publicKey: pulumi.decodeInput(map['publicKey'], pulumi.decodeString),
      redirectUris: pulumi.decodeInput(
        map['redirectUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      refreshTokenOptions: pulumi.decodeObjectInput(
        map['refreshTokenOptions'],
        GetZeroTrustAccessApplicationsResultSaasAppRefreshTokenOptions.fromMap,
      ),
      samlAttributeTransformJsonata: pulumi.decodeInput(
        map['samlAttributeTransformJsonata'],
        pulumi.decodeString,
      ),
      scopes: pulumi.decodeInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      spEntityId: pulumi.decodeInput(map['spEntityId'], pulumi.decodeString),
      ssoEndpoint: pulumi.decodeInput(map['ssoEndpoint'], pulumi.decodeString),
    );
  }
}

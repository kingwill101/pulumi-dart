// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'get_zero_trust_access_identity_providers_result_config_header_attribute.dart';

class GetZeroTrustAccessIdentityProvidersResultConfig {
  /// Your companies TLD
  final pulumi.Input<String> appsDomain;
  /// A list of SAML attribute names that will be added to your signed JWT token and can be used in SAML policy rules.
  final pulumi.Input<List<String>> attributes;
  /// The authorizationEndpoint URL of your IdP
  final pulumi.Input<String> authUrl;
  /// Your okta authorization server id
  final pulumi.Input<String> authorizationServerId;
  /// Your centrify account url
  final pulumi.Input<String> centrifyAccount;
  /// Your centrify app id
  final pulumi.Input<String> centrifyAppId;
  /// The jwksUri endpoint of your IdP to allow the IdP keys to sign the tokens
  final pulumi.Input<String> certsUrl;
  /// Custom claims
  final pulumi.Input<List<String>> claims;
  /// Your OAuth Client ID
  final pulumi.Input<String> clientId;
  /// Your OAuth Client Secret
  ///
  /// The client secret from the Duo Generic OIDC Relying Party metadata.
  final pulumi.Input<String> clientSecret;
  /// Should Cloudflare try to load authentication contexts from your account
  final pulumi.Input<bool> conditionalAccessEnabled;
  /// Your Azure directory uuid
  final pulumi.Input<String> directoryId;
  /// The attribute name for email in the SAML response.
  final pulumi.Input<String> emailAttributeName;
  /// The claim name for email in the idToken response.
  final pulumi.Input<String> emailClaimName;
  /// Enable SAML assertion encryption. When enabled, the Identity Provider will encrypt
  /// SAML assertions using the certificate from the assigned certificate set.
  ///
  /// To enable encryption:
  /// 1. Create a certificate set via POST to `/identity_providers/{id}/saml_certificate`
  /// 2. Set this field to `true` and include `samlCertificateSetId` in the PUT request
  /// 3. Configure the public certificate in your external Identity Provider
  ///
  /// Note: Requires `samlCertificateSetId` to be set when `true`.
  final pulumi.Input<bool> enableEncryption;
  /// Asks the IdP to reauthenticate the user for each SAML authentication request.
  final pulumi.Input<bool> forceAuthn;
  /// Add a list of attribute names that will be returned in the response header from the Access callback.
  final pulumi.Input<List<GetZeroTrustAccessIdentityProvidersResultConfigHeaderAttribute>> headerAttributes;
  /// X509 certificate to verify the signature in the SAML authentication response. Mutually exclusive with `metadataUrl`.
  final pulumi.Input<List<String>> idpPublicCerts;
  /// The issuer URL from the Duo Generic OIDC Relying Party metadata.
  ///
  /// IdP Entity ID or Issuer URL
  final pulumi.Input<String> issuerUrl;
  /// When enabled, the Access login page automatically prompts the user to authenticate with a passkey.
  final pulumi.Input<bool> loginPageAutoPrompt;
  /// The maximum URL length the IdP accepts for the SSO redirect URL.
  /// When the constructed SSO URL would exceed this length, the RelayState
  /// is stored server-side and a short nonce is passed to the IdP instead.
  /// Set this if your IdP enforces a URL length limit.
  final pulumi.Input<int> maxSsoUrlLength;
  /// HTTPS URL of the IdP's SAML metadata document from which Access reads the signing certificates used to verify SAML authentication responses. Mutually exclusive with `idpPublicCerts`.
  final pulumi.Input<String> metadataUrl;
  /// Your okta account url
  final pulumi.Input<String> oktaAccount;
  /// Your OneLogin account url
  final pulumi.Input<String> oneloginAccount;
  /// Your PingOne environment identifier
  final pulumi.Input<String> pingEnvId;
  /// Enable Proof Key for Code Exchange (PKCE)
  final pulumi.Input<bool> pkceEnabled;
  /// Indicates the type of user interaction that is required. prompt=login forces the user to enter their credentials on that request, negating single-sign on. prompt=none is the opposite. It ensures that the user isn't presented with any interactive prompt. If the request can't be completed silently by using single-sign on, the Microsoft identity platform returns an interactionRequired error. prompt=select_account interrupts single sign-on providing account selection experience listing all the accounts either in session or any remembered account or an option to choose to use a different account altogether.
  ///
  /// Configures the prompt behavior for Google authentication.
  /// Available values: "login", "selectAccount", "none", "consent".
  final pulumi.Input<String> prompt;
  final pulumi.Input<String> redirectUrl;
  /// When enabled, only users who are members of your Cloudflare account can authenticate through this identity provider. When disabled, any user with a Cloudflare account can authenticate, subject to your Access policies.
  final pulumi.Input<bool> restrictToAccountMembers;
  /// OAuth scopes
  final pulumi.Input<List<String>> scopes;
  /// Sign the SAML authentication request with Access credentials. To verify the signature, use the public key from the Access certs endpoints.
  final pulumi.Input<bool> signRequest;
  /// URL to send the SAML authentication requests to
  final pulumi.Input<String> ssoTargetUrl;
  /// Should Cloudflare try to load groups from your account
  final pulumi.Input<bool> supportGroups;
  /// The tokenEndpoint URL of your IdP. Updates that change its origin (scheme, host, or port) require clientSecret in the request. Path-only changes do not require client_secret.
  final pulumi.Input<String> tokenUrl;
  /// Whether to use a previously authenticated Access email as a Google login hint when exactly one email matches the Workspace domain.
  final pulumi.Input<bool> useLoginHint;

  /// Creates a new [GetZeroTrustAccessIdentityProvidersResultConfig].
  /// [appsDomain] Your companies TLD
  /// [attributes] A list of SAML attribute names that will be added to your signed JWT token and can be used in SAML policy rules.
  /// [authUrl] The authorizationEndpoint URL of your IdP
  /// [authorizationServerId] Your okta authorization server id
  /// [centrifyAccount] Your centrify account url
  /// [centrifyAppId] Your centrify app id
  /// [certsUrl] The jwksUri endpoint of your IdP to allow the IdP keys to sign the tokens
  /// [claims] Custom claims
  /// [clientId] Your OAuth Client ID
  /// [clientSecret] Your OAuth Client Secret
  /// [conditionalAccessEnabled] Should Cloudflare try to load authentication contexts from your account
  /// [directoryId] Your Azure directory uuid
  /// [emailAttributeName] The attribute name for email in the SAML response.
  /// [emailClaimName] The claim name for email in the idToken response.
  /// [enableEncryption] Enable SAML assertion encryption. When enabled, the Identity Provider will encrypt
  /// [forceAuthn] Asks the IdP to reauthenticate the user for each SAML authentication request.
  /// [headerAttributes] Add a list of attribute names that will be returned in the response header from the Access callback.
  /// [idpPublicCerts] X509 certificate to verify the signature in the SAML authentication response. Mutually exclusive with `metadataUrl`.
  /// [issuerUrl] The issuer URL from the Duo Generic OIDC Relying Party metadata.
  /// [loginPageAutoPrompt] When enabled, the Access login page automatically prompts the user to authenticate with a passkey.
  /// [maxSsoUrlLength] The maximum URL length the IdP accepts for the SSO redirect URL.
  /// [metadataUrl] HTTPS URL of the IdP's SAML metadata document from which Access reads the signing certificates used to verify SAML authentication responses. Mutually exclusive with `idpPublicCerts`.
  /// [oktaAccount] Your okta account url
  /// [oneloginAccount] Your OneLogin account url
  /// [pingEnvId] Your PingOne environment identifier
  /// [pkceEnabled] Enable Proof Key for Code Exchange (PKCE)
  /// [prompt] Indicates the type of user interaction that is required. prompt=login forces the user to enter their credentials on that request, negating single-sign on. prompt=none is the opposite. It ensures that the user isn't presented with any interactive prompt. If the request can't be completed silently by using single-sign on, the Microsoft identity platform returns an interactionRequired error. prompt=select_account interrupts single sign-on providing account selection experience listing all the accounts either in session or any remembered account or an option to choose to use a different account altogether.
  /// [redirectUrl] Required.
  /// [restrictToAccountMembers] When enabled, only users who are members of your Cloudflare account can authenticate through this identity provider. When disabled, any user with a Cloudflare account can authenticate, subject to your Access policies.
  /// [scopes] OAuth scopes
  /// [signRequest] Sign the SAML authentication request with Access credentials. To verify the signature, use the public key from the Access certs endpoints.
  /// [ssoTargetUrl] URL to send the SAML authentication requests to
  /// [supportGroups] Should Cloudflare try to load groups from your account
  /// [tokenUrl] The tokenEndpoint URL of your IdP. Updates that change its origin (scheme, host, or port) require clientSecret in the request. Path-only changes do not require client_secret.
  /// [useLoginHint] Whether to use a previously authenticated Access email as a Google login hint when exactly one email matches the Workspace domain.
  const GetZeroTrustAccessIdentityProvidersResultConfig({
    required this.appsDomain,
    required this.attributes,
    required this.authUrl,
    required this.authorizationServerId,
    required this.centrifyAccount,
    required this.centrifyAppId,
    required this.certsUrl,
    required this.claims,
    required this.clientId,
    required this.clientSecret,
    required this.conditionalAccessEnabled,
    required this.directoryId,
    required this.emailAttributeName,
    required this.emailClaimName,
    required this.enableEncryption,
    required this.forceAuthn,
    required this.headerAttributes,
    required this.idpPublicCerts,
    required this.issuerUrl,
    required this.loginPageAutoPrompt,
    required this.maxSsoUrlLength,
    required this.metadataUrl,
    required this.oktaAccount,
    required this.oneloginAccount,
    required this.pingEnvId,
    required this.pkceEnabled,
    required this.prompt,
    required this.redirectUrl,
    required this.restrictToAccountMembers,
    required this.scopes,
    required this.signRequest,
    required this.ssoTargetUrl,
    required this.supportGroups,
    required this.tokenUrl,
    required this.useLoginHint,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appsDomain': appsDomain,
      'attributes': attributes,
      'authUrl': authUrl,
      'authorizationServerId': authorizationServerId,
      'centrifyAccount': centrifyAccount,
      'centrifyAppId': centrifyAppId,
      'certsUrl': certsUrl,
      'claims': claims,
      'clientId': clientId,
      'clientSecret': clientSecret,
      'conditionalAccessEnabled': conditionalAccessEnabled,
      'directoryId': directoryId,
      'emailAttributeName': emailAttributeName,
      'emailClaimName': emailClaimName,
      'enableEncryption': enableEncryption,
      'forceAuthn': forceAuthn,
      'headerAttributes': pulumi.Input.mapInputValue<List<GetZeroTrustAccessIdentityProvidersResultConfigHeaderAttribute>, List<Map<String, dynamic>>>(headerAttributes, (value) => pulumi.Input.encodeList<GetZeroTrustAccessIdentityProvidersResultConfigHeaderAttribute, Map<String, dynamic>>(value, (value) => value.toMap())),
      'idpPublicCerts': idpPublicCerts,
      'issuerUrl': issuerUrl,
      'loginPageAutoPrompt': loginPageAutoPrompt,
      'maxSsoUrlLength': maxSsoUrlLength,
      'metadataUrl': metadataUrl,
      'oktaAccount': oktaAccount,
      'oneloginAccount': oneloginAccount,
      'pingEnvId': pingEnvId,
      'pkceEnabled': pkceEnabled,
      'prompt': prompt,
      'redirectUrl': redirectUrl,
      'restrictToAccountMembers': restrictToAccountMembers,
      'scopes': scopes,
      'signRequest': signRequest,
      'ssoTargetUrl': ssoTargetUrl,
      'supportGroups': supportGroups,
      'tokenUrl': tokenUrl,
      'useLoginHint': useLoginHint,
    };
  }

  factory GetZeroTrustAccessIdentityProvidersResultConfig.fromMap(Map<String, dynamic> map) {
    return GetZeroTrustAccessIdentityProvidersResultConfig(
      appsDomain: pulumi.Input.fromValue(map['appsDomain'] as String),
      attributes: pulumi.Input.fromValue((map['attributes'] as List).cast<String>()),
      authUrl: pulumi.Input.fromValue(map['authUrl'] as String),
      authorizationServerId: pulumi.Input.fromValue(map['authorizationServerId'] as String),
      centrifyAccount: pulumi.Input.fromValue(map['centrifyAccount'] as String),
      centrifyAppId: pulumi.Input.fromValue(map['centrifyAppId'] as String),
      certsUrl: pulumi.Input.fromValue(map['certsUrl'] as String),
      claims: pulumi.Input.fromValue((map['claims'] as List).cast<String>()),
      clientId: pulumi.Input.fromValue(map['clientId'] as String),
      clientSecret: pulumi.Input.fromValue(map['clientSecret'] as String),
      conditionalAccessEnabled: pulumi.Input.fromValue(map['conditionalAccessEnabled'] as bool),
      directoryId: pulumi.Input.fromValue(map['directoryId'] as String),
      emailAttributeName: pulumi.Input.fromValue(map['emailAttributeName'] as String),
      emailClaimName: pulumi.Input.fromValue(map['emailClaimName'] as String),
      enableEncryption: pulumi.Input.fromValue(map['enableEncryption'] as bool),
      forceAuthn: pulumi.Input.fromValue(map['forceAuthn'] as bool),
      headerAttributes: pulumi.Input.fromValue(pulumi.Input.decodeList<GetZeroTrustAccessIdentityProvidersResultConfigHeaderAttribute>(map['headerAttributes']!, (value) => GetZeroTrustAccessIdentityProvidersResultConfigHeaderAttribute.fromMap((value as Map).cast<String, dynamic>()))),
      idpPublicCerts: pulumi.Input.fromValue((map['idpPublicCerts'] as List).cast<String>()),
      issuerUrl: pulumi.Input.fromValue(map['issuerUrl'] as String),
      loginPageAutoPrompt: pulumi.Input.fromValue(map['loginPageAutoPrompt'] as bool),
      maxSsoUrlLength: pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(map['maxSsoUrlLength'])),
      metadataUrl: pulumi.Input.fromValue(map['metadataUrl'] as String),
      oktaAccount: pulumi.Input.fromValue(map['oktaAccount'] as String),
      oneloginAccount: pulumi.Input.fromValue(map['oneloginAccount'] as String),
      pingEnvId: pulumi.Input.fromValue(map['pingEnvId'] as String),
      pkceEnabled: pulumi.Input.fromValue(map['pkceEnabled'] as bool),
      prompt: pulumi.Input.fromValue(map['prompt'] as String),
      redirectUrl: pulumi.Input.fromValue(map['redirectUrl'] as String),
      restrictToAccountMembers: pulumi.Input.fromValue(map['restrictToAccountMembers'] as bool),
      scopes: pulumi.Input.fromValue((map['scopes'] as List).cast<String>()),
      signRequest: pulumi.Input.fromValue(map['signRequest'] as bool),
      ssoTargetUrl: pulumi.Input.fromValue(map['ssoTargetUrl'] as String),
      supportGroups: pulumi.Input.fromValue(map['supportGroups'] as bool),
      tokenUrl: pulumi.Input.fromValue(map['tokenUrl'] as String),
      useLoginHint: pulumi.Input.fromValue(map['useLoginHint'] as bool),
    );
  }
}

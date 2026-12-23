// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'zero_trust_access_identity_provider_config_header_attribute.dart';

class ZeroTrustAccessIdentityProviderConfig {
  /// Your companies TLD
  final pulumi.Input<String?>? appsDomain;
  /// A list of SAML attribute names that will be added to your signed JWT token and can be used in SAML policy rules.
  final pulumi.Input<List<String>?>? attributes;
  /// The authorizationEndpoint URL of your IdP
  final pulumi.Input<String?>? authUrl;
  /// Your okta authorization server id
  final pulumi.Input<String?>? authorizationServerId;
  /// Your centrify account url
  final pulumi.Input<String?>? centrifyAccount;
  /// Your centrify app id
  final pulumi.Input<String?>? centrifyAppId;
  /// The jwksUri endpoint of your IdP to allow the IdP keys to sign the tokens
  final pulumi.Input<String?>? certsUrl;
  /// Custom claims
  final pulumi.Input<List<String>?>? claims;
  /// Your OAuth Client ID
  final pulumi.Input<String?>? clientId;
  /// Your OAuth Client Secret
  ///
  /// The client secret from the Duo Generic OIDC Relying Party metadata.
  final pulumi.Input<String?>? clientSecret;
  /// Should Cloudflare try to load authentication contexts from your account
  final pulumi.Input<bool?>? conditionalAccessEnabled;
  /// Your Azure directory uuid
  final pulumi.Input<String?>? directoryId;
  /// The attribute name for email in the SAML response.
  final pulumi.Input<String?>? emailAttributeName;
  /// The claim name for email in the idToken response.
  final pulumi.Input<String?>? emailClaimName;
  /// Enable SAML assertion encryption. When enabled, the Identity Provider will encrypt
  /// SAML assertions using the certificate from the assigned certificate set.
  ///
  /// To enable encryption:
  /// 1. Create a certificate set via POST to `/identity_providers/{id}/saml_certificate`
  /// 2. Set this field to `true` and include `samlCertificateSetId` in the PUT request
  /// 3. Configure the public certificate in your external Identity Provider
  ///
  /// Note: Requires `samlCertificateSetId` to be set when `true`.
  final pulumi.Input<bool?>? enableEncryption;
  /// Asks the IdP to reauthenticate the user for each SAML authentication request.
  final pulumi.Input<bool?>? forceAuthn;
  /// Add a list of attribute names that will be returned in the response header from the Access callback.
  final pulumi.Input<List<ZeroTrustAccessIdentityProviderConfigHeaderAttribute>?>? headerAttributes;
  /// X509 certificate to verify the signature in the SAML authentication response. Mutually exclusive with `metadataUrl`.
  final pulumi.Input<List<String>?>? idpPublicCerts;
  /// The issuer URL from the Duo Generic OIDC Relying Party metadata.
  ///
  /// IdP Entity ID or Issuer URL
  final pulumi.Input<String?>? issuerUrl;
  /// When enabled, the Access login page automatically prompts the user to authenticate with a passkey.
  final pulumi.Input<bool?>? loginPageAutoPrompt;
  /// The maximum URL length the IdP accepts for the SSO redirect URL.
  /// When the constructed SSO URL would exceed this length, the RelayState
  /// is stored server-side and a short nonce is passed to the IdP instead.
  /// Set this if your IdP enforces a URL length limit.
  final pulumi.Input<int?>? maxSsoUrlLength;
  /// HTTPS URL of the IdP's SAML metadata document from which Access reads the signing certificates used to verify SAML authentication responses. Mutually exclusive with `idpPublicCerts`.
  final pulumi.Input<String?>? metadataUrl;
  /// Your okta account url
  final pulumi.Input<String?>? oktaAccount;
  /// Your OneLogin account url
  final pulumi.Input<String?>? oneloginAccount;
  /// Your PingOne environment identifier
  final pulumi.Input<String?>? pingEnvId;
  /// Enable Proof Key for Code Exchange (PKCE)
  final pulumi.Input<bool?>? pkceEnabled;
  /// Indicates the type of user interaction that is required. prompt=login forces the user to enter their credentials on that request, negating single-sign on. prompt=none is the opposite. It ensures that the user isn't presented with any interactive prompt. If the request can't be completed silently by using single-sign on, the Microsoft identity platform returns an interactionRequired error. prompt=select_account interrupts single sign-on providing account selection experience listing all the accounts either in session or any remembered account or an option to choose to use a different account altogether.
  ///
  /// Configures the prompt behavior for Google authentication.
  /// Available values: "login", "selectAccount", "none", "consent".
  final pulumi.Input<String?>? prompt;
  final pulumi.Input<String?>? redirectUrl;
  /// When enabled, only users who are members of your Cloudflare account can authenticate through this identity provider. When disabled, any user with a Cloudflare account can authenticate, subject to your Access policies.
  final pulumi.Input<bool?>? restrictToAccountMembers;
  /// OAuth scopes
  final pulumi.Input<List<String>?>? scopes;
  /// Sign the SAML authentication request with Access credentials. To verify the signature, use the public key from the Access certs endpoints.
  final pulumi.Input<bool?>? signRequest;
  /// URL to send the SAML authentication requests to
  final pulumi.Input<String?>? ssoTargetUrl;
  /// Should Cloudflare try to load groups from your account
  final pulumi.Input<bool?>? supportGroups;
  /// The tokenEndpoint URL of your IdP. Updates that change its origin (scheme, host, or port) require clientSecret in the request. Path-only changes do not require client_secret.
  final pulumi.Input<String?>? tokenUrl;
  /// Whether to use a previously authenticated Access email as a Google login hint when exactly one email matches the Workspace domain.
  final pulumi.Input<bool?>? useLoginHint;

  /// Creates a new [ZeroTrustAccessIdentityProviderConfig].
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
  /// [redirectUrl] Optional.
  /// [restrictToAccountMembers] When enabled, only users who are members of your Cloudflare account can authenticate through this identity provider. When disabled, any user with a Cloudflare account can authenticate, subject to your Access policies.
  /// [scopes] OAuth scopes
  /// [signRequest] Sign the SAML authentication request with Access credentials. To verify the signature, use the public key from the Access certs endpoints.
  /// [ssoTargetUrl] URL to send the SAML authentication requests to
  /// [supportGroups] Should Cloudflare try to load groups from your account
  /// [tokenUrl] The tokenEndpoint URL of your IdP. Updates that change its origin (scheme, host, or port) require clientSecret in the request. Path-only changes do not require client_secret.
  /// [useLoginHint] Whether to use a previously authenticated Access email as a Google login hint when exactly one email matches the Workspace domain.
  const ZeroTrustAccessIdentityProviderConfig({
    this.appsDomain,
    this.attributes,
    this.authUrl,
    this.authorizationServerId,
    this.centrifyAccount,
    this.centrifyAppId,
    this.certsUrl,
    this.claims,
    this.clientId,
    this.clientSecret,
    this.conditionalAccessEnabled,
    this.directoryId,
    this.emailAttributeName,
    this.emailClaimName,
    this.enableEncryption,
    this.forceAuthn,
    this.headerAttributes,
    this.idpPublicCerts,
    this.issuerUrl,
    this.loginPageAutoPrompt,
    this.maxSsoUrlLength,
    this.metadataUrl,
    this.oktaAccount,
    this.oneloginAccount,
    this.pingEnvId,
    this.pkceEnabled,
    this.prompt,
    this.redirectUrl,
    this.restrictToAccountMembers,
    this.scopes,
    this.signRequest,
    this.ssoTargetUrl,
    this.supportGroups,
    this.tokenUrl,
    this.useLoginHint,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appsDomain': ?appsDomain,
      'attributes': ?attributes,
      'authUrl': ?authUrl,
      'authorizationServerId': ?authorizationServerId,
      'centrifyAccount': ?centrifyAccount,
      'centrifyAppId': ?centrifyAppId,
      'certsUrl': ?certsUrl,
      'claims': ?claims,
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'conditionalAccessEnabled': ?conditionalAccessEnabled,
      'directoryId': ?directoryId,
      'emailAttributeName': ?emailAttributeName,
      'emailClaimName': ?emailClaimName,
      'enableEncryption': ?enableEncryption,
      'forceAuthn': ?forceAuthn,
      'headerAttributes': ?pulumi.Input.mapOptionalInputValue<List<ZeroTrustAccessIdentityProviderConfigHeaderAttribute>, List<Map<String, dynamic>>>(headerAttributes, (value) => pulumi.Input.encodeList<ZeroTrustAccessIdentityProviderConfigHeaderAttribute, Map<String, dynamic>>(value, (value) => value.toMap())),
      'idpPublicCerts': ?idpPublicCerts,
      'issuerUrl': ?issuerUrl,
      'loginPageAutoPrompt': ?loginPageAutoPrompt,
      'maxSsoUrlLength': ?maxSsoUrlLength,
      'metadataUrl': ?metadataUrl,
      'oktaAccount': ?oktaAccount,
      'oneloginAccount': ?oneloginAccount,
      'pingEnvId': ?pingEnvId,
      'pkceEnabled': ?pkceEnabled,
      'prompt': ?prompt,
      'redirectUrl': ?redirectUrl,
      'restrictToAccountMembers': ?restrictToAccountMembers,
      'scopes': ?scopes,
      'signRequest': ?signRequest,
      'ssoTargetUrl': ?ssoTargetUrl,
      'supportGroups': ?supportGroups,
      'tokenUrl': ?tokenUrl,
      'useLoginHint': ?useLoginHint,
    };
  }

  factory ZeroTrustAccessIdentityProviderConfig.fromMap(Map<String, dynamic> map) {
    return ZeroTrustAccessIdentityProviderConfig(
      appsDomain: (() { final guardedValue = map['appsDomain']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      attributes: (() { final guardedValue = map['attributes']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<String>()); })(),
      authUrl: (() { final guardedValue = map['authUrl']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      authorizationServerId: (() { final guardedValue = map['authorizationServerId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      centrifyAccount: (() { final guardedValue = map['centrifyAccount']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      centrifyAppId: (() { final guardedValue = map['centrifyAppId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      certsUrl: (() { final guardedValue = map['certsUrl']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      claims: (() { final guardedValue = map['claims']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<String>()); })(),
      clientId: (() { final guardedValue = map['clientId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      clientSecret: (() { final guardedValue = map['clientSecret']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      conditionalAccessEnabled: (() { final guardedValue = map['conditionalAccessEnabled']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      directoryId: (() { final guardedValue = map['directoryId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      emailAttributeName: (() { final guardedValue = map['emailAttributeName']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      emailClaimName: (() { final guardedValue = map['emailClaimName']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      enableEncryption: (() { final guardedValue = map['enableEncryption']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      forceAuthn: (() { final guardedValue = map['forceAuthn']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      headerAttributes: (() { final guardedValue = map['headerAttributes']; if (guardedValue == null) return null; return pulumi.Input.fromValue(pulumi.Input.decodeList<ZeroTrustAccessIdentityProviderConfigHeaderAttribute>(guardedValue, (value) => ZeroTrustAccessIdentityProviderConfigHeaderAttribute.fromMap((value as Map).cast<String, dynamic>()))); })(),
      idpPublicCerts: (() { final guardedValue = map['idpPublicCerts']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<String>()); })(),
      issuerUrl: (() { final guardedValue = map['issuerUrl']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      loginPageAutoPrompt: (() { final guardedValue = map['loginPageAutoPrompt']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      maxSsoUrlLength: (() { final guardedValue = map['maxSsoUrlLength']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      metadataUrl: (() { final guardedValue = map['metadataUrl']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      oktaAccount: (() { final guardedValue = map['oktaAccount']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      oneloginAccount: (() { final guardedValue = map['oneloginAccount']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      pingEnvId: (() { final guardedValue = map['pingEnvId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      pkceEnabled: (() { final guardedValue = map['pkceEnabled']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      prompt: (() { final guardedValue = map['prompt']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      redirectUrl: (() { final guardedValue = map['redirectUrl']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      restrictToAccountMembers: (() { final guardedValue = map['restrictToAccountMembers']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      scopes: (() { final guardedValue = map['scopes']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<String>()); })(),
      signRequest: (() { final guardedValue = map['signRequest']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      ssoTargetUrl: (() { final guardedValue = map['ssoTargetUrl']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      supportGroups: (() { final guardedValue = map['supportGroups']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      tokenUrl: (() { final guardedValue = map['tokenUrl']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      useLoginHint: (() { final guardedValue = map['useLoginHint']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_access_identity_provider_config_header_attribute.dart';

class const ZeroTrustAccessIdentityProviderConfig({
  /// Your companies TLD
  final pulumi.Input<String?>? appsDomain,

  /// A list of SAML attribute names that will be added to your signed JWT token and can be used in SAML policy rules.
  final pulumi.Input<List<String>?>? attributes,

  /// The authorizationEndpoint URL of your IdP
  final pulumi.Input<String?>? authUrl,

  /// Your okta authorization server id
  final pulumi.Input<String?>? authorizationServerId,

  /// Your centrify account url
  final pulumi.Input<String?>? centrifyAccount,

  /// Your centrify app id
  final pulumi.Input<String?>? centrifyAppId,

  /// The jwksUri endpoint of your IdP to allow the IdP keys to sign the tokens
  final pulumi.Input<String?>? certsUrl,

  /// Custom claims
  final pulumi.Input<List<String>?>? claims,

  /// Your OAuth Client ID
  final pulumi.Input<String?>? clientId,

  /// Your OAuth Client Secret
  ///
  /// The client secret from the Duo Generic OIDC Relying Party metadata.
  final pulumi.Input<String?>? clientSecret,

  /// Should Cloudflare try to load authentication contexts from your account
  final pulumi.Input<bool?>? conditionalAccessEnabled,

  /// Your Azure directory uuid
  final pulumi.Input<String?>? directoryId,

  /// The attribute name for email in the SAML response.
  final pulumi.Input<String?>? emailAttributeName,

  /// The claim name for email in the idToken response.
  final pulumi.Input<String?>? emailClaimName,

  /// Enable SAML assertion encryption. When enabled, the Identity Provider will encrypt
  /// SAML assertions using the certificate from the assigned certificate set.
  ///
  /// To enable encryption:
  /// 1. Create a certificate set via POST to `/identity_providers/{id}/saml_certificate`
  /// 2. Set this field to `true` and include `samlCertificateSetId` in the PUT request
  /// 3. Configure the public certificate in your external Identity Provider
  ///
  /// Note: Requires `samlCertificateSetId` to be set when `true`.
  final pulumi.Input<bool?>? enableEncryption,

  /// Asks the IdP to reauthenticate the user for each SAML authentication request.
  final pulumi.Input<bool?>? forceAuthn,

  /// Add a list of attribute names that will be returned in the response header from the Access callback.
  final pulumi.Input<
    List<ZeroTrustAccessIdentityProviderConfigHeaderAttribute>?
  >?
  headerAttributes,

  /// X509 certificate to verify the signature in the SAML authentication response. Mutually exclusive with `metadataUrl`.
  final pulumi.Input<List<String>?>? idpPublicCerts,

  /// The issuer URL from the Duo Generic OIDC Relying Party metadata.
  ///
  /// IdP Entity ID or Issuer URL
  final pulumi.Input<String?>? issuerUrl,

  /// When enabled, the Access login page automatically prompts the user to authenticate with a passkey.
  final pulumi.Input<bool?>? loginPageAutoPrompt,

  /// The maximum URL length the IdP accepts for the SSO redirect URL.
  /// When the constructed SSO URL would exceed this length, the RelayState
  /// is stored server-side and a short nonce is passed to the IdP instead.
  /// Set this if your IdP enforces a URL length limit.
  final pulumi.Input<int?>? maxSsoUrlLength,

  /// HTTPS URL of the IdP's SAML metadata document from which Access reads the signing certificates used to verify SAML authentication responses. Mutually exclusive with `idpPublicCerts`.
  final pulumi.Input<String?>? metadataUrl,

  /// Your okta account url
  final pulumi.Input<String?>? oktaAccount,

  /// Your OneLogin account url
  final pulumi.Input<String?>? oneloginAccount,

  /// Your PingOne environment identifier
  final pulumi.Input<String?>? pingEnvId,

  /// Enable Proof Key for Code Exchange (PKCE)
  final pulumi.Input<bool?>? pkceEnabled,

  /// Indicates the type of user interaction that is required. prompt=login forces the user to enter their credentials on that request, negating single-sign on. prompt=none is the opposite. It ensures that the user isn't presented with any interactive prompt. If the request can't be completed silently by using single-sign on, the Microsoft identity platform returns an interactionRequired error. prompt=select_account interrupts single sign-on providing account selection experience listing all the accounts either in session or any remembered account or an option to choose to use a different account altogether.
  ///
  /// Configures the prompt behavior for Google authentication.
  /// Available values: "login", "selectAccount", "none", "consent".
  final pulumi.Input<String?>? prompt,
  final pulumi.Input<String?>? redirectUrl,

  /// When enabled, only users who are members of your Cloudflare account can authenticate through this identity provider. When disabled, any user with a Cloudflare account can authenticate, subject to your Access policies.
  final pulumi.Input<bool?>? restrictToAccountMembers,

  /// OAuth scopes
  final pulumi.Input<List<String>?>? scopes,

  /// Sign the SAML authentication request with Access credentials. To verify the signature, use the public key from the Access certs endpoints.
  final pulumi.Input<bool?>? signRequest,

  /// URL to send the SAML authentication requests to
  final pulumi.Input<String?>? ssoTargetUrl,

  /// Should Cloudflare try to load groups from your account
  final pulumi.Input<bool?>? supportGroups,

  /// The tokenEndpoint URL of your IdP. Updates that change its origin (scheme, host, or port) require clientSecret in the request. Path-only changes do not require client_secret.
  final pulumi.Input<String?>? tokenUrl,

  /// Whether to use a previously authenticated Access email as a Google login hint when exactly one email matches the Workspace domain.
  final pulumi.Input<bool?>? useLoginHint,
}) {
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
      'headerAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustAccessIdentityProviderConfigHeaderAttribute>,
            List<Map<String, dynamic>>
          >(
            headerAttributes,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustAccessIdentityProviderConfigHeaderAttribute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appsDomain: pulumi.decodeOptionalInput(
        map['appsDomain'],
        pulumi.decodeString,
      ),
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      authUrl: pulumi.decodeOptionalInput(map['authUrl'], pulumi.decodeString),
      authorizationServerId: pulumi.decodeOptionalInput(
        map['authorizationServerId'],
        pulumi.decodeString,
      ),
      centrifyAccount: pulumi.decodeOptionalInput(
        map['centrifyAccount'],
        pulumi.decodeString,
      ),
      centrifyAppId: pulumi.decodeOptionalInput(
        map['centrifyAppId'],
        pulumi.decodeString,
      ),
      certsUrl: pulumi.decodeOptionalInput(
        map['certsUrl'],
        pulumi.decodeString,
      ),
      claims: pulumi.decodeOptionalInput(
        map['claims'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      conditionalAccessEnabled: pulumi.decodeOptionalInput(
        map['conditionalAccessEnabled'],
        pulumi.decodeBool,
      ),
      directoryId: pulumi.decodeOptionalInput(
        map['directoryId'],
        pulumi.decodeString,
      ),
      emailAttributeName: pulumi.decodeOptionalInput(
        map['emailAttributeName'],
        pulumi.decodeString,
      ),
      emailClaimName: pulumi.decodeOptionalInput(
        map['emailClaimName'],
        pulumi.decodeString,
      ),
      enableEncryption: pulumi.decodeOptionalInput(
        map['enableEncryption'],
        pulumi.decodeBool,
      ),
      forceAuthn: pulumi.decodeOptionalInput(
        map['forceAuthn'],
        pulumi.decodeBool,
      ),
      headerAttributes: pulumi.decodeOptionalInput(
        map['headerAttributes'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustAccessIdentityProviderConfigHeaderAttribute.fromMap,
        ),
      ),
      idpPublicCerts: pulumi.decodeOptionalInput(
        map['idpPublicCerts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      issuerUrl: pulumi.decodeOptionalInput(
        map['issuerUrl'],
        pulumi.decodeString,
      ),
      loginPageAutoPrompt: pulumi.decodeOptionalInput(
        map['loginPageAutoPrompt'],
        pulumi.decodeBool,
      ),
      maxSsoUrlLength: pulumi.decodeOptionalInput(
        map['maxSsoUrlLength'],
        pulumi.decodeInt,
      ),
      metadataUrl: pulumi.decodeOptionalInput(
        map['metadataUrl'],
        pulumi.decodeString,
      ),
      oktaAccount: pulumi.decodeOptionalInput(
        map['oktaAccount'],
        pulumi.decodeString,
      ),
      oneloginAccount: pulumi.decodeOptionalInput(
        map['oneloginAccount'],
        pulumi.decodeString,
      ),
      pingEnvId: pulumi.decodeOptionalInput(
        map['pingEnvId'],
        pulumi.decodeString,
      ),
      pkceEnabled: pulumi.decodeOptionalInput(
        map['pkceEnabled'],
        pulumi.decodeBool,
      ),
      prompt: pulumi.decodeOptionalInput(map['prompt'], pulumi.decodeString),
      redirectUrl: pulumi.decodeOptionalInput(
        map['redirectUrl'],
        pulumi.decodeString,
      ),
      restrictToAccountMembers: pulumi.decodeOptionalInput(
        map['restrictToAccountMembers'],
        pulumi.decodeBool,
      ),
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      signRequest: pulumi.decodeOptionalInput(
        map['signRequest'],
        pulumi.decodeBool,
      ),
      ssoTargetUrl: pulumi.decodeOptionalInput(
        map['ssoTargetUrl'],
        pulumi.decodeString,
      ),
      supportGroups: pulumi.decodeOptionalInput(
        map['supportGroups'],
        pulumi.decodeBool,
      ),
      tokenUrl: pulumi.decodeOptionalInput(
        map['tokenUrl'],
        pulumi.decodeString,
      ),
      useLoginHint: pulumi.decodeOptionalInput(
        map['useLoginHint'],
        pulumi.decodeBool,
      ),
    );
  }
}

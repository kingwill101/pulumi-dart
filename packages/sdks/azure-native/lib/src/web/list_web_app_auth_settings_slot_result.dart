// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listWebAppAuthSettingsSlot.
class const ListWebAppAuthSettingsSlotResult({
  /// Gets a JSON string containing the Azure AD Acl settings.
  final String? aadClaimsAuthorization,

  /// Login parameters to send to the OpenID Connect authorization endpoint when
  /// a user logs in. Each parameter must be in the form "key=value".
  final List<String>? additionalLoginParams,

  /// Allowed audience values to consider when validating JSON Web Tokens issued by
  /// Azure Active Directory. Note that the &lt;code&gt;ClientID&lt;/code&gt; value is always considered an
  /// allowed audience, regardless of this setting.
  final List<String>? allowedAudiences,

  /// External URLs that can be redirected to as part of logging in or logging out of the app. Note that the query string part of the URL is ignored.
  /// This is an advanced setting typically only needed by Windows Store application backends.
  /// Note that URLs within the current domain are always implicitly allowed.
  final List<String>? allowedExternalRedirectUrls,

  /// The path of the config file containing auth settings.
  /// If the path is relative, base will the site's root directory.
  final String? authFilePath,

  /// The Client ID of this relying party application, known as the client_id.
  /// This setting is required for enabling OpenID Connection authentication with Azure Active Directory or
  /// other 3rd party OpenID Connect providers.
  /// More information on OpenID Connect: http://openid.net/specs/openid-connect-core-1_0.html
  final String? clientId,

  /// The Client Secret of this relying party application (in Azure Active Directory, this is also referred to as the Key).
  /// This setting is optional. If no client secret is configured, the OpenID Connect implicit auth flow is used to authenticate end users.
  /// Otherwise, the OpenID Connect Authorization Code Flow is used to authenticate end users.
  /// More information on OpenID Connect: http://openid.net/specs/openid-connect-core-1_0.html
  final String? clientSecret,

  /// An alternative to the client secret, that is the thumbprint of a certificate used for signing purposes. This property acts as
  /// a replacement for the Client Secret. It is also optional.
  final String? clientSecretCertificateThumbprint,

  /// The app setting name that contains the client secret of the relying party application.
  final String? clientSecretSettingName,

  /// The ConfigVersion of the Authentication / Authorization feature in use for the current app.
  /// The setting in this value can control the behavior of the control plane for Authentication / Authorization.
  final String? configVersion,

  /// The default authentication provider to use when multiple providers are configured.
  /// This setting is only needed if multiple providers are configured and the unauthenticated client
  /// action is set to "RedirectToLoginPage".
  final String? defaultProvider,

  /// &lt;code&gt;true&lt;/code&gt; if the Authentication / Authorization feature is enabled for the current app; otherwise, &lt;code&gt;false&lt;/code&gt;.
  final bool? enabled,

  /// The App ID of the Facebook app used for login.
  /// This setting is required for enabling Facebook Login.
  /// Facebook Login documentation: https://developers.facebook.com/docs/facebook-login
  final String? facebookAppId,

  /// The App Secret of the Facebook app used for Facebook Login.
  /// This setting is required for enabling Facebook Login.
  /// Facebook Login documentation: https://developers.facebook.com/docs/facebook-login
  final String? facebookAppSecret,

  /// The app setting name that contains the app secret used for Facebook Login.
  final String? facebookAppSecretSettingName,

  /// The OAuth 2.0 scopes that will be requested as part of Facebook Login authentication.
  /// This setting is optional.
  /// Facebook Login documentation: https://developers.facebook.com/docs/facebook-login
  final List<String>? facebookOAuthScopes,

  /// The Client Id of the GitHub app used for login.
  /// This setting is required for enabling Github login
  final String? gitHubClientId,

  /// The Client Secret of the GitHub app used for Github Login.
  /// This setting is required for enabling Github login.
  final String? gitHubClientSecret,

  /// The app setting name that contains the client secret of the Github
  /// app used for GitHub Login.
  final String? gitHubClientSecretSettingName,

  /// The OAuth 2.0 scopes that will be requested as part of GitHub Login authentication.
  /// This setting is optional
  final List<String>? gitHubOAuthScopes,

  /// The OpenID Connect Client ID for the Google web application.
  /// This setting is required for enabling Google Sign-In.
  /// Google Sign-In documentation: https://developers.google.com/identity/sign-in/web/
  final String? googleClientId,

  /// The client secret associated with the Google web application.
  /// This setting is required for enabling Google Sign-In.
  /// Google Sign-In documentation: https://developers.google.com/identity/sign-in/web/
  final String? googleClientSecret,

  /// The app setting name that contains the client secret associated with
  /// the Google web application.
  final String? googleClientSecretSettingName,

  /// The OAuth 2.0 scopes that will be requested as part of Google Sign-In authentication.
  /// This setting is optional. If not specified, "openid", "profile", and "email" are used as default scopes.
  /// Google Sign-In documentation: https://developers.google.com/identity/sign-in/web/
  final List<String>? googleOAuthScopes,

  /// Resource Id.
  final String? id,

  /// "true" if the auth config settings should be read from a file,
  /// "false" otherwise
  final String? isAuthFromFile,

  /// The OpenID Connect Issuer URI that represents the entity which issues access tokens for this application.
  /// When using Azure Active Directory, this value is the URI of the directory tenant, e.g. `https://sts.windows.net/{tenant-guid}/`.
  /// This URI is a case-sensitive identifier for the token issuer.
  /// More information on OpenID Connect Discovery: http://openid.net/specs/openid-connect-discovery-1_0.html
  final String? issuer,

  /// Kind of resource.
  final String? kind,

  /// The OAuth 2.0 client ID that was created for the app used for authentication.
  /// This setting is required for enabling Microsoft Account authentication.
  /// Microsoft Account OAuth documentation: https://dev.onedrive.com/auth/msa_oauth.htm
  final String? microsoftAccountClientId,

  /// The OAuth 2.0 client secret that was created for the app used for authentication.
  /// This setting is required for enabling Microsoft Account authentication.
  /// Microsoft Account OAuth documentation: https://dev.onedrive.com/auth/msa_oauth.htm
  final String? microsoftAccountClientSecret,

  /// The app setting name containing the OAuth 2.0 client secret that was created for the
  /// app used for authentication.
  final String? microsoftAccountClientSecretSettingName,

  /// The OAuth 2.0 scopes that will be requested as part of Microsoft Account authentication.
  /// This setting is optional. If not specified, "wl.basic" is used as the default scope.
  /// Microsoft Account Scopes and permissions documentation: https://msdn.microsoft.com/en-us/library/dn631845.aspx
  final List<String>? microsoftAccountOAuthScopes,

  /// Resource Name.
  final String? name,

  /// The RuntimeVersion of the Authentication / Authorization feature in use for the current app.
  /// The setting in this value can control the behavior of certain features in the Authentication / Authorization module.
  final String? runtimeVersion,

  /// The number of hours after session token expiration that a session token can be used to
  /// call the token refresh API. The default is 72 hours.
  final double? tokenRefreshExtensionHours,

  /// &lt;code&gt;true&lt;/code&gt; to durably store platform-specific security tokens that are obtained during login flows; otherwise, &lt;code&gt;false&lt;/code&gt;.
  /// The default is &lt;code&gt;false&lt;/code&gt;.
  final bool? tokenStoreEnabled,

  /// The OAuth 1.0a consumer key of the Twitter application used for sign-in.
  /// This setting is required for enabling Twitter Sign-In.
  /// Twitter Sign-In documentation: https://dev.twitter.com/web/sign-in
  final String? twitterConsumerKey,

  /// The OAuth 1.0a consumer secret of the Twitter application used for sign-in.
  /// This setting is required for enabling Twitter Sign-In.
  /// Twitter Sign-In documentation: https://dev.twitter.com/web/sign-in
  final String? twitterConsumerSecret,

  /// The app setting name that contains the OAuth 1.0a consumer secret of the Twitter
  /// application used for sign-in.
  final String? twitterConsumerSecretSettingName,

  /// Resource type.
  final String? type,

  /// The action to take when an unauthenticated client attempts to access the app.
  final String? unauthenticatedClientAction,

  /// Gets a value indicating whether the issuer should be a valid HTTPS url and be validated as such.
  final bool? validateIssuer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadClaimsAuthorization': ?aadClaimsAuthorization,
      'additionalLoginParams': ?additionalLoginParams,
      'allowedAudiences': ?allowedAudiences,
      'allowedExternalRedirectUrls': ?allowedExternalRedirectUrls,
      'authFilePath': ?authFilePath,
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'clientSecretCertificateThumbprint': ?clientSecretCertificateThumbprint,
      'clientSecretSettingName': ?clientSecretSettingName,
      'configVersion': ?configVersion,
      'defaultProvider': ?defaultProvider,
      'enabled': ?enabled,
      'facebookAppId': ?facebookAppId,
      'facebookAppSecret': ?facebookAppSecret,
      'facebookAppSecretSettingName': ?facebookAppSecretSettingName,
      'facebookOAuthScopes': ?facebookOAuthScopes,
      'gitHubClientId': ?gitHubClientId,
      'gitHubClientSecret': ?gitHubClientSecret,
      'gitHubClientSecretSettingName': ?gitHubClientSecretSettingName,
      'gitHubOAuthScopes': ?gitHubOAuthScopes,
      'googleClientId': ?googleClientId,
      'googleClientSecret': ?googleClientSecret,
      'googleClientSecretSettingName': ?googleClientSecretSettingName,
      'googleOAuthScopes': ?googleOAuthScopes,
      'id': ?id,
      'isAuthFromFile': ?isAuthFromFile,
      'issuer': ?issuer,
      'kind': ?kind,
      'microsoftAccountClientId': ?microsoftAccountClientId,
      'microsoftAccountClientSecret': ?microsoftAccountClientSecret,
      'microsoftAccountClientSecretSettingName':
          ?microsoftAccountClientSecretSettingName,
      'microsoftAccountOAuthScopes': ?microsoftAccountOAuthScopes,
      'name': ?name,
      'runtimeVersion': ?runtimeVersion,
      'tokenRefreshExtensionHours': ?tokenRefreshExtensionHours,
      'tokenStoreEnabled': ?tokenStoreEnabled,
      'twitterConsumerKey': ?twitterConsumerKey,
      'twitterConsumerSecret': ?twitterConsumerSecret,
      'twitterConsumerSecretSettingName': ?twitterConsumerSecretSettingName,
      'type': ?type,
      'unauthenticatedClientAction': ?unauthenticatedClientAction,
      'validateIssuer': ?validateIssuer,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aadClaimsAuthorization: pulumi.decodeOptional(
        map['aadClaimsAuthorization'],
        pulumi.decodeString,
      ),
      additionalLoginParams: pulumi.decodeOptional(
        map['additionalLoginParams'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedAudiences: pulumi.decodeOptional(
        map['allowedAudiences'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedExternalRedirectUrls: pulumi.decodeOptional(
        map['allowedExternalRedirectUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      authFilePath: pulumi.decodeOptional(
        map['authFilePath'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeOptional(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeOptional(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      clientSecretCertificateThumbprint: pulumi.decodeOptional(
        map['clientSecretCertificateThumbprint'],
        pulumi.decodeString,
      ),
      clientSecretSettingName: pulumi.decodeOptional(
        map['clientSecretSettingName'],
        pulumi.decodeString,
      ),
      configVersion: pulumi.decodeOptional(
        map['configVersion'],
        pulumi.decodeString,
      ),
      defaultProvider: pulumi.decodeOptional(
        map['defaultProvider'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      facebookAppId: pulumi.decodeOptional(
        map['facebookAppId'],
        pulumi.decodeString,
      ),
      facebookAppSecret: pulumi.decodeOptional(
        map['facebookAppSecret'],
        pulumi.decodeString,
      ),
      facebookAppSecretSettingName: pulumi.decodeOptional(
        map['facebookAppSecretSettingName'],
        pulumi.decodeString,
      ),
      facebookOAuthScopes: pulumi.decodeOptional(
        map['facebookOAuthScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      gitHubClientId: pulumi.decodeOptional(
        map['gitHubClientId'],
        pulumi.decodeString,
      ),
      gitHubClientSecret: pulumi.decodeOptional(
        map['gitHubClientSecret'],
        pulumi.decodeString,
      ),
      gitHubClientSecretSettingName: pulumi.decodeOptional(
        map['gitHubClientSecretSettingName'],
        pulumi.decodeString,
      ),
      gitHubOAuthScopes: pulumi.decodeOptional(
        map['gitHubOAuthScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      googleClientId: pulumi.decodeOptional(
        map['googleClientId'],
        pulumi.decodeString,
      ),
      googleClientSecret: pulumi.decodeOptional(
        map['googleClientSecret'],
        pulumi.decodeString,
      ),
      googleClientSecretSettingName: pulumi.decodeOptional(
        map['googleClientSecretSettingName'],
        pulumi.decodeString,
      ),
      googleOAuthScopes: pulumi.decodeOptional(
        map['googleOAuthScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isAuthFromFile: pulumi.decodeOptional(
        map['isAuthFromFile'],
        pulumi.decodeString,
      ),
      issuer: pulumi.decodeOptional(map['issuer'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      microsoftAccountClientId: pulumi.decodeOptional(
        map['microsoftAccountClientId'],
        pulumi.decodeString,
      ),
      microsoftAccountClientSecret: pulumi.decodeOptional(
        map['microsoftAccountClientSecret'],
        pulumi.decodeString,
      ),
      microsoftAccountClientSecretSettingName: pulumi.decodeOptional(
        map['microsoftAccountClientSecretSettingName'],
        pulumi.decodeString,
      ),
      microsoftAccountOAuthScopes: pulumi.decodeOptional(
        map['microsoftAccountOAuthScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      runtimeVersion: pulumi.decodeOptional(
        map['runtimeVersion'],
        pulumi.decodeString,
      ),
      tokenRefreshExtensionHours: pulumi.decodeOptional(
        map['tokenRefreshExtensionHours'],
        pulumi.decodeNumber,
      ),
      tokenStoreEnabled: pulumi.decodeOptional(
        map['tokenStoreEnabled'],
        pulumi.decodeBool,
      ),
      twitterConsumerKey: pulumi.decodeOptional(
        map['twitterConsumerKey'],
        pulumi.decodeString,
      ),
      twitterConsumerSecret: pulumi.decodeOptional(
        map['twitterConsumerSecret'],
        pulumi.decodeString,
      ),
      twitterConsumerSecretSettingName: pulumi.decodeOptional(
        map['twitterConsumerSecretSettingName'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      unauthenticatedClientAction: pulumi.decodeOptional(
        map['unauthenticatedClientAction'],
        pulumi.decodeString,
      ),
      validateIssuer: pulumi.decodeOptional(
        map['validateIssuer'],
        pulumi.decodeBool,
      ),
    );
  }
}

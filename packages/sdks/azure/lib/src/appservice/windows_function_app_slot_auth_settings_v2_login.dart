// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WindowsFunctionAppSlotAuthSettingsV2Login({
  /// External URLs that can be redirected to as part of logging in or logging out of the app. This is an advanced setting typically only needed by Windows Store application backends.
  ///
  /// &gt; **Note:** URLs within the current domain are always implicitly allowed.
  final pulumi.Input<List<String>?>? allowedExternalRedirectUrls,

  /// The method by which cookies expire. Possible values include: `FixedTime`, and `IdentityProviderDerived`. Defaults to `FixedTime`.
  final pulumi.Input<String?>? cookieExpirationConvention,

  /// The time after the request is made when the session cookie should expire. Defaults to `08:00:00`.
  final pulumi.Input<String?>? cookieExpirationTime,

  /// The endpoint to which logout requests should be made.
  final pulumi.Input<String?>? logoutEndpoint,

  /// The time after the request is made when the nonce should expire. Defaults to `00:05:00`.
  final pulumi.Input<String?>? nonceExpirationTime,

  /// Should the fragments from the request be preserved after the login request is made. Defaults to `false`.
  final pulumi.Input<bool?>? preserveUrlFragmentsForLogins,

  /// The number of hours after session token expiration that a session token can be used to call the token refresh API. Defaults to `72` hours.
  final pulumi.Input<double?>? tokenRefreshExtensionTime,

  /// Should the Token Store configuration Enabled. Defaults to `false`
  final pulumi.Input<bool?>? tokenStoreEnabled,

  /// The directory path in the App Filesystem in which the tokens will be stored.
  final pulumi.Input<String?>? tokenStorePath,

  /// The name of the app setting which contains the SAS URL of the blob storage containing the tokens.
  final pulumi.Input<String?>? tokenStoreSasSettingName,

  /// Should the nonce be validated while completing the login flow. Defaults to `true`.
  final pulumi.Input<bool?>? validateNonce,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedExternalRedirectUrls': ?allowedExternalRedirectUrls,
      'cookieExpirationConvention': ?cookieExpirationConvention,
      'cookieExpirationTime': ?cookieExpirationTime,
      'logoutEndpoint': ?logoutEndpoint,
      'nonceExpirationTime': ?nonceExpirationTime,
      'preserveUrlFragmentsForLogins': ?preserveUrlFragmentsForLogins,
      'tokenRefreshExtensionTime': ?tokenRefreshExtensionTime,
      'tokenStoreEnabled': ?tokenStoreEnabled,
      'tokenStorePath': ?tokenStorePath,
      'tokenStoreSasSettingName': ?tokenStoreSasSettingName,
      'validateNonce': ?validateNonce,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedExternalRedirectUrls: pulumi.decodeOptionalInput(
        map['allowedExternalRedirectUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cookieExpirationConvention: pulumi.decodeOptionalInput(
        map['cookieExpirationConvention'],
        pulumi.decodeString,
      ),
      cookieExpirationTime: pulumi.decodeOptionalInput(
        map['cookieExpirationTime'],
        pulumi.decodeString,
      ),
      logoutEndpoint: pulumi.decodeOptionalInput(
        map['logoutEndpoint'],
        pulumi.decodeString,
      ),
      nonceExpirationTime: pulumi.decodeOptionalInput(
        map['nonceExpirationTime'],
        pulumi.decodeString,
      ),
      preserveUrlFragmentsForLogins: pulumi.decodeOptionalInput(
        map['preserveUrlFragmentsForLogins'],
        pulumi.decodeBool,
      ),
      tokenRefreshExtensionTime: pulumi.decodeOptionalInput(
        map['tokenRefreshExtensionTime'],
        pulumi.decodeNumber,
      ),
      tokenStoreEnabled: pulumi.decodeOptionalInput(
        map['tokenStoreEnabled'],
        pulumi.decodeBool,
      ),
      tokenStorePath: pulumi.decodeOptionalInput(
        map['tokenStorePath'],
        pulumi.decodeString,
      ),
      tokenStoreSasSettingName: pulumi.decodeOptionalInput(
        map['tokenStoreSasSettingName'],
        pulumi.decodeString,
      ),
      validateNonce: pulumi.decodeOptionalInput(
        map['validateNonce'],
        pulumi.decodeBool,
      ),
    );
  }
}

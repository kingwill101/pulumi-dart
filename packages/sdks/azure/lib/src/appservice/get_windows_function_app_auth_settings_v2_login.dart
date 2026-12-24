// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWindowsFunctionAppAuthSettingsV2Login({
  /// External URLs that can be redirected to as part of logging in or logging out of the app.
  required final pulumi.Input<List<String>> allowedExternalRedirectUrls,

  /// The method by which cookies expire.
  required final pulumi.Input<String> cookieExpirationConvention,

  /// The time after the request is made when the session cookie should expire.
  required final pulumi.Input<String> cookieExpirationTime,

  /// The endpoint to which logout requests are made.
  required final pulumi.Input<String> logoutEndpoint,

  /// The time after the request is made when the nonce should expire.
  required final pulumi.Input<String> nonceExpirationTime,

  /// Are the fragments from the request preserved after the login request is made.
  required final pulumi.Input<bool> preserveUrlFragmentsForLogins,

  /// The number of hours after session token expiration that a session token can be used to call the token refresh API.
  required final pulumi.Input<double> tokenRefreshExtensionTime,

  /// Is the Token Store configuration Enabled.
  required final pulumi.Input<bool> tokenStoreEnabled,

  /// The directory path in the App Filesystem in which the tokens are stored.
  required final pulumi.Input<String> tokenStorePath,

  /// The name of the app setting which contains the SAS URL of the blob storage containing the tokens.
  required final pulumi.Input<String> tokenStoreSasSettingName,

  /// Is the nonce validated while completing the login flow.
  required final pulumi.Input<bool> validateNonce,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedExternalRedirectUrls': allowedExternalRedirectUrls,
      'cookieExpirationConvention': cookieExpirationConvention,
      'cookieExpirationTime': cookieExpirationTime,
      'logoutEndpoint': logoutEndpoint,
      'nonceExpirationTime': nonceExpirationTime,
      'preserveUrlFragmentsForLogins': preserveUrlFragmentsForLogins,
      'tokenRefreshExtensionTime': tokenRefreshExtensionTime,
      'tokenStoreEnabled': tokenStoreEnabled,
      'tokenStorePath': tokenStorePath,
      'tokenStoreSasSettingName': tokenStoreSasSettingName,
      'validateNonce': validateNonce,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedExternalRedirectUrls: pulumi.decodeInput(
        map['allowedExternalRedirectUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cookieExpirationConvention: pulumi.decodeInput(
        map['cookieExpirationConvention'],
        pulumi.decodeString,
      ),
      cookieExpirationTime: pulumi.decodeInput(
        map['cookieExpirationTime'],
        pulumi.decodeString,
      ),
      logoutEndpoint: pulumi.decodeInput(
        map['logoutEndpoint'],
        pulumi.decodeString,
      ),
      nonceExpirationTime: pulumi.decodeInput(
        map['nonceExpirationTime'],
        pulumi.decodeString,
      ),
      preserveUrlFragmentsForLogins: pulumi.decodeInput(
        map['preserveUrlFragmentsForLogins'],
        pulumi.decodeBool,
      ),
      tokenRefreshExtensionTime: pulumi.decodeInput(
        map['tokenRefreshExtensionTime'],
        pulumi.decodeNumber,
      ),
      tokenStoreEnabled: pulumi.decodeInput(
        map['tokenStoreEnabled'],
        pulumi.decodeBool,
      ),
      tokenStorePath: pulumi.decodeInput(
        map['tokenStorePath'],
        pulumi.decodeString,
      ),
      tokenStoreSasSettingName: pulumi.decodeInput(
        map['tokenStoreSasSettingName'],
        pulumi.decodeString,
      ),
      validateNonce: pulumi.decodeInput(
        map['validateNonce'],
        pulumi.decodeBool,
      ),
    );
  }
}

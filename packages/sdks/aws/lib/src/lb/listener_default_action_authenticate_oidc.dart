// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ListenerDefaultActionAuthenticateOidc({
  /// Query parameters to include in the redirect request to the authorization endpoint. Max: 10.
  final pulumi.Input<Map<String, String>?>? authenticationRequestExtraParams,

  /// Authorization endpoint of the IdP.
  required final pulumi.Input<String> authorizationEndpoint,

  /// OAuth 2.0 client identifier.
  required final pulumi.Input<String> clientId,

  /// OAuth 2.0 client secret.
  required final pulumi.Input<String> clientSecret,

  /// OIDC issuer identifier of the IdP.
  required final pulumi.Input<String> issuer,

  /// Behavior if the user is not authenticated. Valid values: `deny`, `allow` and `authenticate`
  final pulumi.Input<String?>? onUnauthenticatedRequest,

  /// Set of user claims to be requested from the IdP.
  final pulumi.Input<String?>? scope,

  /// Name of the cookie used to maintain session information.
  final pulumi.Input<String?>? sessionCookieName,

  /// Maximum duration of the authentication session, in seconds.
  final pulumi.Input<int?>? sessionTimeout,

  /// Token endpoint of the IdP.
  required final pulumi.Input<String> tokenEndpoint,

  /// User info endpoint of the IdP.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> userInfoEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationRequestExtraParams': ?authenticationRequestExtraParams,
      'authorizationEndpoint': authorizationEndpoint,
      'clientId': clientId,
      'clientSecret': clientSecret,
      'issuer': issuer,
      'onUnauthenticatedRequest': ?onUnauthenticatedRequest,
      'scope': ?scope,
      'sessionCookieName': ?sessionCookieName,
      'sessionTimeout': ?sessionTimeout,
      'tokenEndpoint': tokenEndpoint,
      'userInfoEndpoint': userInfoEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationRequestExtraParams: pulumi.decodeOptionalInput(
        map['authenticationRequestExtraParams'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      authorizationEndpoint: pulumi.decodeInput(
        map['authorizationEndpoint'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      issuer: pulumi.decodeInput(map['issuer'], pulumi.decodeString),
      onUnauthenticatedRequest: pulumi.decodeOptionalInput(
        map['onUnauthenticatedRequest'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
      sessionCookieName: pulumi.decodeOptionalInput(
        map['sessionCookieName'],
        pulumi.decodeString,
      ),
      sessionTimeout: pulumi.decodeOptionalInput(
        map['sessionTimeout'],
        pulumi.decodeInt,
      ),
      tokenEndpoint: pulumi.decodeInput(
        map['tokenEndpoint'],
        pulumi.decodeString,
      ),
      userInfoEndpoint: pulumi.decodeInput(
        map['userInfoEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}

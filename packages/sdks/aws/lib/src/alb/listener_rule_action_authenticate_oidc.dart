// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ListenerRuleActionAuthenticateOidc({
  /// The query parameters to include in the redirect request to the authorization endpoint. Max: 10.
  final pulumi.Input<Map<String, String>?>? authenticationRequestExtraParams,

  /// The authorization endpoint of the IdP.
  required final pulumi.Input<String> authorizationEndpoint,

  /// The OAuth 2.0 client identifier.
  required final pulumi.Input<String> clientId,

  /// The OAuth 2.0 client secret.
  required final pulumi.Input<String> clientSecret,

  /// The OIDC issuer identifier of the IdP.
  required final pulumi.Input<String> issuer,

  /// The behavior if the user is not authenticated. Valid values: `deny`, `allow` and `authenticate`
  final pulumi.Input<String?>? onUnauthenticatedRequest,

  /// The set of user claims to be requested from the IdP.
  final pulumi.Input<String?>? scope,

  /// The name of the cookie used to maintain session information.
  final pulumi.Input<String?>? sessionCookieName,

  /// The maximum duration of the authentication session, in seconds.
  final pulumi.Input<int?>? sessionTimeout,

  /// The token endpoint of the IdP.
  required final pulumi.Input<String> tokenEndpoint,

  /// The user info endpoint of the IdP.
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

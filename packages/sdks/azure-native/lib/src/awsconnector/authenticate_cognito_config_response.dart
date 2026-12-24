// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of AuthenticateCognitoConfig
class const AuthenticateCognitoConfigResponse({
  /// The query parameters (up to 10) to include in the redirect request to the authorization endpoint.
  final pulumi.Input<Map<String, String>?>? authenticationRequestExtraParams,

  /// The behavior if the user is not authenticated. The following are possible values:  +  deny```` - Return an HTTP 401 Unauthorized error.  +  allow```` - Allow the request to be forwarded to the target.  +  authenticate```` - Redirect the request to the IdP authorization endpoint. This is the default value.
  final pulumi.Input<String?>? onUnauthenticatedRequest,

  /// The set of user claims to be requested from the IdP. The default is ``openid``. To verify which scope values your IdP supports and how to separate multiple values, see the documentation for your IdP.
  final pulumi.Input<String?>? scope,

  /// The name of the cookie used to maintain session information. The default is AWSELBAuthSessionCookie.
  final pulumi.Input<String?>? sessionCookieName,

  /// The maximum duration of the authentication session, in seconds. The default is 604800 seconds (7 days).
  final pulumi.Input<String?>? sessionTimeout,

  /// The Amazon Resource Name (ARN) of the Amazon Cognito user pool.
  final pulumi.Input<String?>? userPoolArn,

  /// The ID of the Amazon Cognito user pool client.
  final pulumi.Input<String?>? userPoolClientId,

  /// The domain prefix or fully-qualified domain name of the Amazon Cognito user pool.
  final pulumi.Input<String?>? userPoolDomain,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationRequestExtraParams': ?authenticationRequestExtraParams,
      'onUnauthenticatedRequest': ?onUnauthenticatedRequest,
      'scope': ?scope,
      'sessionCookieName': ?sessionCookieName,
      'sessionTimeout': ?sessionTimeout,
      'userPoolArn': ?userPoolArn,
      'userPoolClientId': ?userPoolClientId,
      'userPoolDomain': ?userPoolDomain,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationRequestExtraParams: pulumi.decodeOptionalInput(
        map['authenticationRequestExtraParams'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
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
        pulumi.decodeString,
      ),
      userPoolArn: pulumi.decodeOptionalInput(
        map['userPoolArn'],
        pulumi.decodeString,
      ),
      userPoolClientId: pulumi.decodeOptionalInput(
        map['userPoolClientId'],
        pulumi.decodeString,
      ),
      userPoolDomain: pulumi.decodeOptionalInput(
        map['userPoolDomain'],
        pulumi.decodeString,
      ),
    );
  }
}

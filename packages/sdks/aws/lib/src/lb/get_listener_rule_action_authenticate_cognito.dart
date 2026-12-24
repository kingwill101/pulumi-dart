// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetListenerRuleActionAuthenticateCognito({
  /// Set of additional parameters for the request.
  /// Detailed below.
  required final pulumi.Input<Map<String, String>>
  authenticationRequestExtraParams,

  /// Behavior when the client is not authenticated.
  required final pulumi.Input<String> onUnauthenticatedRequest,

  /// Set of user claims requested.
  required final pulumi.Input<String> scope,

  /// Name of the cookie used to maintain session information.
  required final pulumi.Input<String> sessionCookieName,

  /// Maximum duration of the authentication session in seconds.
  required final pulumi.Input<int> sessionTimeout,

  /// ARN of the Cognito user pool.
  required final pulumi.Input<String> userPoolArn,

  /// ID of the Cognito user pool client.
  required final pulumi.Input<String> userPoolClientId,

  /// Domain prefix or fully-qualified domain name of the Cognito user pool.
  required final pulumi.Input<String> userPoolDomain,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationRequestExtraParams': authenticationRequestExtraParams,
      'onUnauthenticatedRequest': onUnauthenticatedRequest,
      'scope': scope,
      'sessionCookieName': sessionCookieName,
      'sessionTimeout': sessionTimeout,
      'userPoolArn': userPoolArn,
      'userPoolClientId': userPoolClientId,
      'userPoolDomain': userPoolDomain,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationRequestExtraParams: pulumi.decodeInput(
        map['authenticationRequestExtraParams'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      onUnauthenticatedRequest: pulumi.decodeInput(
        map['onUnauthenticatedRequest'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      sessionCookieName: pulumi.decodeInput(
        map['sessionCookieName'],
        pulumi.decodeString,
      ),
      sessionTimeout: pulumi.decodeInput(
        map['sessionTimeout'],
        pulumi.decodeInt,
      ),
      userPoolArn: pulumi.decodeInput(map['userPoolArn'], pulumi.decodeString),
      userPoolClientId: pulumi.decodeInput(
        map['userPoolClientId'],
        pulumi.decodeString,
      ),
      userPoolDomain: pulumi.decodeInput(
        map['userPoolDomain'],
        pulumi.decodeString,
      ),
    );
  }
}

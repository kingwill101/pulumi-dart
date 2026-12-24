// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FlexibleAppVersionApiConfig({
  /// Action to take when users access resources that require authentication.
  /// Default value is `AUTH_FAIL_ACTION_REDIRECT`.
  /// Possible values are: `AUTH_FAIL_ACTION_REDIRECT`, `AUTH_FAIL_ACTION_UNAUTHORIZED`.
  final pulumi.Input<String?>? authFailAction,

  /// Level of login required to access this resource.
  /// Default value is `LOGIN_OPTIONAL`.
  /// Possible values are: `LOGIN_OPTIONAL`, `LOGIN_ADMIN`, `LOGIN_REQUIRED`.
  final pulumi.Input<String?>? login,

  /// Path to the script from the application root directory.
  required final pulumi.Input<String> script,

  /// Security (HTTPS) enforcement for this URL.
  /// Possible values are: `SECURE_DEFAULT`, `SECURE_NEVER`, `SECURE_OPTIONAL`, `SECURE_ALWAYS`.
  final pulumi.Input<String?>? securityLevel,

  /// URL to serve the endpoint at.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authFailAction': ?authFailAction,
      'login': ?login,
      'script': script,
      'securityLevel': ?securityLevel,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authFailAction: pulumi.decodeOptionalInput(
        map['authFailAction'],
        pulumi.decodeString,
      ),
      login: pulumi.decodeOptionalInput(map['login'], pulumi.decodeString),
      script: pulumi.decodeInput(map['script'], pulumi.decodeString),
      securityLevel: pulumi.decodeOptionalInput(
        map['securityLevel'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}

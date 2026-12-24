// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Google Cloud Endpoints (https://cloud.google.com/endpoints) configuration for API handlers.
class const ApiConfigHandlerResponseAppengineV1beta({
  /// Action to take when users access resources that require authentication. Defaults to redirect.
  required final pulumi.Input<String> authFailAction,

  /// Level of login required to access this resource. Defaults to optional.
  required final pulumi.Input<String> login,

  /// Path to the script from the application root directory.
  required final pulumi.Input<String> script,

  /// Security (HTTPS) enforcement for this URL.
  required final pulumi.Input<String> securityLevel,

  /// URL to serve the endpoint at.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authFailAction': authFailAction,
      'login': login,
      'script': script,
      'securityLevel': securityLevel,
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authFailAction: pulumi.decodeInput(
        map['authFailAction'],
        pulumi.decodeString,
      ),
      login: pulumi.decodeInput(map['login'], pulumi.decodeString),
      script: pulumi.decodeInput(map['script'], pulumi.decodeString),
      securityLevel: pulumi.decodeInput(
        map['securityLevel'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}

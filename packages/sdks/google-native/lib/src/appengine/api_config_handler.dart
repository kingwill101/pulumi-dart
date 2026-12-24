// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_config_handler_auth_fail_action.dart';
import 'api_config_handler_login.dart';
import 'api_config_handler_security_level.dart';

/// Google Cloud Endpoints (https://cloud.google.com/endpoints) configuration for API handlers.
class const ApiConfigHandler({
  /// Action to take when users access resources that require authentication. Defaults to redirect.
  final pulumi.Input<ApiConfigHandlerAuthFailAction?>? authFailAction,

  /// Level of login required to access this resource. Defaults to optional.
  final pulumi.Input<ApiConfigHandlerLogin?>? login,

  /// Path to the script from the application root directory.
  final pulumi.Input<String?>? script,

  /// Security (HTTPS) enforcement for this URL.
  final pulumi.Input<ApiConfigHandlerSecurityLevel?>? securityLevel,

  /// URL to serve the endpoint at.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authFailAction':
          ?pulumi.Input.mapOptionalInputValue<
            ApiConfigHandlerAuthFailAction,
            String
          >(authFailAction, (value) => value.wireValue),
      'login':
          ?pulumi.Input.mapOptionalInputValue<ApiConfigHandlerLogin, String>(
            login,
            (value) => value.wireValue,
          ),
      'script': ?script,
      'securityLevel':
          ?pulumi.Input.mapOptionalInputValue<
            ApiConfigHandlerSecurityLevel,
            String
          >(securityLevel, (value) => value.wireValue),
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authFailAction: pulumi.decodeEnumOptionalInput(
        map['authFailAction'],
        ApiConfigHandlerAuthFailAction.fromValue,
      ),
      login: pulumi.decodeEnumOptionalInput(
        map['login'],
        ApiConfigHandlerLogin.fromValue,
      ),
      script: pulumi.decodeOptionalInput(map['script'], pulumi.decodeString),
      securityLevel: pulumi.decodeEnumOptionalInput(
        map['securityLevel'],
        ApiConfigHandlerSecurityLevel.fromValue,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}

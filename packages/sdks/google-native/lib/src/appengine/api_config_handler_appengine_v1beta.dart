// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_config_handler_auth_fail_action_appengine_v1beta.dart';
import 'api_config_handler_login_appengine_v1beta.dart';
import 'api_config_handler_security_level_appengine_v1beta.dart';

/// Google Cloud Endpoints (https://cloud.google.com/endpoints) configuration for API handlers.
class const ApiConfigHandlerAppengineV1beta({
  /// Action to take when users access resources that require authentication. Defaults to redirect.
  final pulumi.Input<ApiConfigHandlerAuthFailActionAppengineV1beta?>?
  authFailAction,

  /// Level of login required to access this resource. Defaults to optional.
  final pulumi.Input<ApiConfigHandlerLoginAppengineV1beta?>? login,

  /// Path to the script from the application root directory.
  final pulumi.Input<String?>? script,

  /// Security (HTTPS) enforcement for this URL.
  final pulumi.Input<ApiConfigHandlerSecurityLevelAppengineV1beta?>?
  securityLevel,

  /// URL to serve the endpoint at.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authFailAction':
          ?pulumi.Input.mapOptionalInputValue<
            ApiConfigHandlerAuthFailActionAppengineV1beta,
            String
          >(authFailAction, (value) => value.wireValue),
      'login':
          ?pulumi.Input.mapOptionalInputValue<
            ApiConfigHandlerLoginAppengineV1beta,
            String
          >(login, (value) => value.wireValue),
      'script': ?script,
      'securityLevel':
          ?pulumi.Input.mapOptionalInputValue<
            ApiConfigHandlerSecurityLevelAppengineV1beta,
            String
          >(securityLevel, (value) => value.wireValue),
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authFailAction: pulumi.decodeEnumOptionalInput(
        map['authFailAction'],
        ApiConfigHandlerAuthFailActionAppengineV1beta.fromValue,
      ),
      login: pulumi.decodeEnumOptionalInput(
        map['login'],
        ApiConfigHandlerLoginAppengineV1beta.fromValue,
      ),
      script: pulumi.decodeOptionalInput(map['script'], pulumi.decodeString),
      securityLevel: pulumi.decodeEnumOptionalInput(
        map['securityLevel'],
        ApiConfigHandlerSecurityLevelAppengineV1beta.fromValue,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}

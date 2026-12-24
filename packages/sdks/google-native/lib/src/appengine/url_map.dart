// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_endpoint_handler.dart';
import 'script_handler.dart';
import 'static_files_handler.dart';
import 'url_map_auth_fail_action.dart';
import 'url_map_login.dart';
import 'url_map_redirect_http_response_code.dart';
import 'url_map_security_level.dart';

/// URL pattern and description of how the URL should be handled. App Engine can handle URLs by executing application code or by serving static files uploaded with the version, such as images, CSS, or JavaScript.
class const UrlMap({
  /// Uses API Endpoints to handle requests.
  final pulumi.Input<ApiEndpointHandler?>? apiEndpoint,

  /// Action to take when users access resources that require authentication. Defaults to redirect.
  final pulumi.Input<UrlMapAuthFailAction?>? authFailAction,

  /// Level of login required to access this resource. Not supported for Node.js in the App Engine standard environment.
  final pulumi.Input<UrlMapLogin?>? login,

  /// 30x code to use when performing redirects for the secure field. Defaults to 302.
  final pulumi.Input<UrlMapRedirectHttpResponseCode?>? redirectHttpResponseCode,

  /// Executes a script to handle the requests that match this URL pattern. Only the auto value is supported for Node.js in the App Engine standard environment, for example "script": "auto".
  final pulumi.Input<ScriptHandler?>? script,

  /// Security (HTTPS) enforcement for this URL.
  final pulumi.Input<UrlMapSecurityLevel?>? securityLevel,

  /// Returns the contents of a file, such as an image, as the response.
  final pulumi.Input<StaticFilesHandler?>? staticFiles,

  /// URL prefix. Uses regular expression syntax, which means regexp special characters must be escaped, but should not contain groupings. All URLs that begin with this prefix are handled by this handler, using the portion of the URL after the prefix as part of the file path.
  final pulumi.Input<String?>? urlRegex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            ApiEndpointHandler,
            Map<String, dynamic>
          >(apiEndpoint, (value) => value.toMap()),
      'authFailAction':
          ?pulumi.Input.mapOptionalInputValue<UrlMapAuthFailAction, String>(
            authFailAction,
            (value) => value.wireValue,
          ),
      'login': ?pulumi.Input.mapOptionalInputValue<UrlMapLogin, String>(
        login,
        (value) => value.wireValue,
      ),
      'redirectHttpResponseCode':
          ?pulumi.Input.mapOptionalInputValue<
            UrlMapRedirectHttpResponseCode,
            String
          >(redirectHttpResponseCode, (value) => value.wireValue),
      'script':
          ?pulumi.Input.mapOptionalInputValue<
            ScriptHandler,
            Map<String, dynamic>
          >(script, (value) => value.toMap()),
      'securityLevel':
          ?pulumi.Input.mapOptionalInputValue<UrlMapSecurityLevel, String>(
            securityLevel,
            (value) => value.wireValue,
          ),
      'staticFiles':
          ?pulumi.Input.mapOptionalInputValue<
            StaticFilesHandler,
            Map<String, dynamic>
          >(staticFiles, (value) => value.toMap()),
      'urlRegex': ?urlRegex,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiEndpoint: pulumi.decodeOptionalObjectInput(
        map['apiEndpoint'],
        ApiEndpointHandler.fromMap,
      ),
      authFailAction: pulumi.decodeEnumOptionalInput(
        map['authFailAction'],
        UrlMapAuthFailAction.fromValue,
      ),
      login: pulumi.decodeEnumOptionalInput(
        map['login'],
        UrlMapLogin.fromValue,
      ),
      redirectHttpResponseCode: pulumi.decodeEnumOptionalInput(
        map['redirectHttpResponseCode'],
        UrlMapRedirectHttpResponseCode.fromValue,
      ),
      script: pulumi.decodeOptionalObjectInput(
        map['script'],
        ScriptHandler.fromMap,
      ),
      securityLevel: pulumi.decodeEnumOptionalInput(
        map['securityLevel'],
        UrlMapSecurityLevel.fromValue,
      ),
      staticFiles: pulumi.decodeOptionalObjectInput(
        map['staticFiles'],
        StaticFilesHandler.fromMap,
      ),
      urlRegex: pulumi.decodeOptionalInput(
        map['urlRegex'],
        pulumi.decodeString,
      ),
    );
  }
}

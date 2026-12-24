// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_endpoint_handler_response_appengine_v1beta.dart';
import 'script_handler_response_appengine_v1beta.dart';
import 'static_files_handler_response_appengine_v1beta.dart';

/// URL pattern and description of how the URL should be handled. App Engine can handle URLs by executing application code or by serving static files uploaded with the version, such as images, CSS, or JavaScript.
class const UrlMapResponseAppengineV1beta({
  /// Uses API Endpoints to handle requests.
  required final pulumi.Input<ApiEndpointHandlerResponseAppengineV1beta>
  apiEndpoint,

  /// Action to take when users access resources that require authentication. Defaults to redirect.
  required final pulumi.Input<String> authFailAction,

  /// Level of login required to access this resource. Not supported for Node.js in the App Engine standard environment.
  required final pulumi.Input<String> login,

  /// 30x code to use when performing redirects for the secure field. Defaults to 302.
  required final pulumi.Input<String> redirectHttpResponseCode,

  /// Executes a script to handle the requests that match this URL pattern. Only the auto value is supported for Node.js in the App Engine standard environment, for example "script": "auto".
  required final pulumi.Input<ScriptHandlerResponseAppengineV1beta> script,

  /// Security (HTTPS) enforcement for this URL.
  required final pulumi.Input<String> securityLevel,

  /// Returns the contents of a file, such as an image, as the response.
  required final pulumi.Input<StaticFilesHandlerResponseAppengineV1beta>
  staticFiles,

  /// URL prefix. Uses regular expression syntax, which means regexp special characters must be escaped, but should not contain groupings. All URLs that begin with this prefix are handled by this handler, using the portion of the URL after the prefix as part of the file path.
  required final pulumi.Input<String> urlRegex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiEndpoint':
          pulumi.Input.mapInputValue<
            ApiEndpointHandlerResponseAppengineV1beta,
            Map<String, dynamic>
          >(apiEndpoint, (value) => value.toMap()),
      'authFailAction': authFailAction,
      'login': login,
      'redirectHttpResponseCode': redirectHttpResponseCode,
      'script':
          pulumi.Input.mapInputValue<
            ScriptHandlerResponseAppengineV1beta,
            Map<String, dynamic>
          >(script, (value) => value.toMap()),
      'securityLevel': securityLevel,
      'staticFiles':
          pulumi.Input.mapInputValue<
            StaticFilesHandlerResponseAppengineV1beta,
            Map<String, dynamic>
          >(staticFiles, (value) => value.toMap()),
      'urlRegex': urlRegex,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiEndpoint: pulumi.decodeObjectInput(
        map['apiEndpoint'],
        ApiEndpointHandlerResponseAppengineV1beta.fromMap,
      ),
      authFailAction: pulumi.decodeInput(
        map['authFailAction'],
        pulumi.decodeString,
      ),
      login: pulumi.decodeInput(map['login'], pulumi.decodeString),
      redirectHttpResponseCode: pulumi.decodeInput(
        map['redirectHttpResponseCode'],
        pulumi.decodeString,
      ),
      script: pulumi.decodeObjectInput(
        map['script'],
        ScriptHandlerResponseAppengineV1beta.fromMap,
      ),
      securityLevel: pulumi.decodeInput(
        map['securityLevel'],
        pulumi.decodeString,
      ),
      staticFiles: pulumi.decodeObjectInput(
        map['staticFiles'],
        StaticFilesHandlerResponseAppengineV1beta.fromMap,
      ),
      urlRegex: pulumi.decodeInput(map['urlRegex'], pulumi.decodeString),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flexible_app_version_handler_script.dart';
import 'flexible_app_version_handler_static_files.dart';

class const FlexibleAppVersionHandler({
  /// Actions to take when the user is not logged in.
  /// Possible values are: `AUTH_FAIL_ACTION_REDIRECT`, `AUTH_FAIL_ACTION_UNAUTHORIZED`.
  final pulumi.Input<String?>? authFailAction,

  /// Methods to restrict access to a URL based on login status.
  /// Possible values are: `LOGIN_OPTIONAL`, `LOGIN_ADMIN`, `LOGIN_REQUIRED`.
  final pulumi.Input<String?>? login,

  /// 30x code to use when performing redirects for the secure field.
  /// Possible values are: `REDIRECT_HTTP_RESPONSE_CODE_301`, `REDIRECT_HTTP_RESPONSE_CODE_302`, `REDIRECT_HTTP_RESPONSE_CODE_303`, `REDIRECT_HTTP_RESPONSE_CODE_307`.
  final pulumi.Input<String?>? redirectHttpResponseCode,

  /// Executes a script to handle the requests that match this URL pattern.
  /// Only the auto value is supported for Node.js in the App Engine standard environment, for example "script:" "auto".
  /// Structure is documented below.
  final pulumi.Input<FlexibleAppVersionHandlerScript?>? script,

  /// Security (HTTPS) enforcement for this URL.
  /// Possible values are: `SECURE_DEFAULT`, `SECURE_NEVER`, `SECURE_OPTIONAL`, `SECURE_ALWAYS`.
  final pulumi.Input<String?>? securityLevel,

  /// Files served directly to the user for a given URL, such as images, CSS stylesheets, or JavaScript source files.
  /// Static file handlers describe which files in the application directory are static files, and which URLs serve them.
  /// Structure is documented below.
  final pulumi.Input<FlexibleAppVersionHandlerStaticFiles?>? staticFiles,

  /// URL prefix. Uses regular expression syntax, which means regexp special characters must be escaped, but should not contain groupings.
  /// All URLs that begin with this prefix are handled by this handler, using the portion of the URL after the prefix as part of the file path.
  final pulumi.Input<String?>? urlRegex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authFailAction': ?authFailAction,
      'login': ?login,
      'redirectHttpResponseCode': ?redirectHttpResponseCode,
      'script':
          ?pulumi.Input.mapOptionalInputValue<
            FlexibleAppVersionHandlerScript,
            Map<String, dynamic>
          >(script, (value) => value.toMap()),
      'securityLevel': ?securityLevel,
      'staticFiles':
          ?pulumi.Input.mapOptionalInputValue<
            FlexibleAppVersionHandlerStaticFiles,
            Map<String, dynamic>
          >(staticFiles, (value) => value.toMap()),
      'urlRegex': ?urlRegex,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authFailAction: pulumi.decodeOptionalInput(
        map['authFailAction'],
        pulumi.decodeString,
      ),
      login: pulumi.decodeOptionalInput(map['login'], pulumi.decodeString),
      redirectHttpResponseCode: pulumi.decodeOptionalInput(
        map['redirectHttpResponseCode'],
        pulumi.decodeString,
      ),
      script: pulumi.decodeOptionalObjectInput(
        map['script'],
        FlexibleAppVersionHandlerScript.fromMap,
      ),
      securityLevel: pulumi.decodeOptionalInput(
        map['securityLevel'],
        pulumi.decodeString,
      ),
      staticFiles: pulumi.decodeOptionalObjectInput(
        map['staticFiles'],
        FlexibleAppVersionHandlerStaticFiles.fromMap,
      ),
      urlRegex: pulumi.decodeOptionalInput(
        map['urlRegex'],
        pulumi.decodeString,
      ),
    );
  }
}

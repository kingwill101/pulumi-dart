// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Model for API authentication with session cookie.
class const SessionAuthModelResponse({
  /// HTTP request headers to session service endpoint.
  final pulumi.Input<Map<String, String>?>? headers,

  /// Indicating whether API key is set in HTTP POST payload.
  final pulumi.Input<bool?>? isPostPayloadJson,

  /// The password attribute name.
  required final pulumi.Input<Map<String, String>> password,

  /// Query parameters to session service endpoint.
  final pulumi.Input<dynamic>? queryParameters,

  /// Session id attribute name from HTTP response header.
  final pulumi.Input<String?>? sessionIdName,

  /// HTTP request URL to session service endpoint.
  final pulumi.Input<String?>? sessionLoginRequestUri,

  /// Session timeout in minutes.
  final pulumi.Input<int?>? sessionTimeoutInMinutes,

  /// Type of paging
  /// Expected value is 'Session'.
  required final pulumi.Input<String> type,

  /// The user name attribute key value.
  required final pulumi.Input<Map<String, String>> userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headers': ?headers,
      'isPostPayloadJson': ?isPostPayloadJson,
      'password': password,
      'queryParameters': ?queryParameters,
      'sessionIdName': ?sessionIdName,
      'sessionLoginRequestUri': ?sessionLoginRequestUri,
      'sessionTimeoutInMinutes': ?sessionTimeoutInMinutes,
      'type': type,
      'userName': userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      isPostPayloadJson: pulumi.decodeOptionalInput(
        map['isPostPayloadJson'],
        pulumi.decodeBool,
      ),
      password: pulumi.decodeInput(
        map['password'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      queryParameters: pulumi.decodeOptionalInput(
        map['queryParameters'],
        (value) => value,
      ),
      sessionIdName: pulumi.decodeOptionalInput(
        map['sessionIdName'],
        pulumi.decodeString,
      ),
      sessionLoginRequestUri: pulumi.decodeOptionalInput(
        map['sessionLoginRequestUri'],
        pulumi.decodeString,
      ),
      sessionTimeoutInMinutes: pulumi.decodeOptionalInput(
        map['sessionTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userName: pulumi.decodeInput(
        map['userName'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

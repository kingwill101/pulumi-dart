// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HttpRequestResponse({
  /// Gets or sets the authentication method of the request.
  final pulumi.Input<dynamic>? authentication,

  /// Gets or sets the request body.
  final pulumi.Input<String?>? body,

  /// Gets or sets the headers.
  final pulumi.Input<Map<String, String>?>? headers,

  /// Gets or sets the method of the request.
  final pulumi.Input<String?>? method,

  /// Gets or sets the URI of the request.
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication': ?authentication,
      'body': ?body,
      'headers': ?headers,
      'method': ?method,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalInput(
        map['authentication'],
        (value) => value,
      ),
      body: pulumi.decodeOptionalInput(map['body'], pulumi.decodeString),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      method: pulumi.decodeOptionalInput(map['method'], pulumi.decodeString),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}

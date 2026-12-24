// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HttpRouteRuleActionDirectResponse({
  /// Response body as base64 encoded bytes. Maximum body size is 4096B.
  final pulumi.Input<String?>? bytesBody,

  /// Status to return as part of HTTP Response. Must be a positive integer.
  required final pulumi.Input<int> status,

  /// Response body as a string. Maximum body length is 1024 characters.
  final pulumi.Input<String?>? stringBody,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bytesBody': ?bytesBody,
      'status': status,
      'stringBody': ?stringBody,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bytesBody: pulumi.decodeOptionalInput(
        map['bytesBody'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeInt),
      stringBody: pulumi.decodeOptionalInput(
        map['stringBody'],
        pulumi.decodeString,
      ),
    );
  }
}

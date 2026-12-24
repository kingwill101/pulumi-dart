// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of FixedResponseConfig
class const FixedResponseConfigResponse({
  /// The content type. Valid Values: text/plain | text/css | text/html | application/javascript | application/json
  final pulumi.Input<String?>? contentType,

  /// The message.
  final pulumi.Input<String?>? messageBody,

  /// The HTTP response code (2XX, 4XX, or 5XX).
  final pulumi.Input<String?>? statusCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentType': ?contentType,
      'messageBody': ?messageBody,
      'statusCode': ?statusCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentType: pulumi.decodeOptionalInput(
        map['contentType'],
        pulumi.decodeString,
      ),
      messageBody: pulumi.decodeOptionalInput(
        map['messageBody'],
        pulumi.decodeString,
      ),
      statusCode: pulumi.decodeOptionalInput(
        map['statusCode'],
        pulumi.decodeString,
      ),
    );
  }
}

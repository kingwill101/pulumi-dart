// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ListenerDefaultActionFixedResponse({
  /// Content type. Valid values are `text/plain`, `text/css`, `text/html`, `application/javascript` and `application/json`.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> contentType,

  /// Message body.
  final pulumi.Input<String?>? messageBody,

  /// HTTP response code. Valid values are `2XX`, `4XX`, or `5XX`.
  final pulumi.Input<String?>? statusCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentType': contentType,
      'messageBody': ?messageBody,
      'statusCode': ?statusCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentType: pulumi.decodeInput(map['contentType'], pulumi.decodeString),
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

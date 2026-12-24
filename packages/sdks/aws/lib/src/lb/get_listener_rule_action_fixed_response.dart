// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetListenerRuleActionFixedResponse({
  /// Content type of the response.
  required final pulumi.Input<String> contentType,

  /// Message body of the response.
  required final pulumi.Input<String> messageBody,

  /// The HTTP redirect code.
  required final pulumi.Input<String> statusCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentType': contentType,
      'messageBody': messageBody,
      'statusCode': statusCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentType: pulumi.decodeInput(map['contentType'], pulumi.decodeString),
      messageBody: pulumi.decodeInput(map['messageBody'], pulumi.decodeString),
      statusCode: pulumi.decodeInput(map['statusCode'], pulumi.decodeString),
    );
  }
}

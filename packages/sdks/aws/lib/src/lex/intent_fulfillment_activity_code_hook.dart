// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IntentFulfillmentActivityCodeHook({
  /// The version of the request-response that you want Amazon Lex to use
  /// to invoke your Lambda function. For more information, see
  /// [Using Lambda Functions](https://docs.aws.amazon.com/lex/latest/dg/using-lambda.html). Must be less than or equal to 5 characters in length.
  required final pulumi.Input<String> messageVersion,

  /// ARN of the Lambda function.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'messageVersion': messageVersion, 'uri': uri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      messageVersion: pulumi.decodeInput(
        map['messageVersion'],
        pulumi.decodeString,
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}

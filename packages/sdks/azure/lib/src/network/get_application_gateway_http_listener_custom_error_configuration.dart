// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetApplicationGatewayHttpListenerCustomErrorConfiguration({
  /// Error page URL of the application gateway custom error.
  required final pulumi.Input<String> customErrorPageUrl,

  /// The ID of the Rewrite Rule Set
  required final pulumi.Input<String> id,

  /// Status code of the application gateway custom error.
  required final pulumi.Input<String> statusCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customErrorPageUrl': customErrorPageUrl,
      'id': id,
      'statusCode': statusCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customErrorPageUrl: pulumi.decodeInput(
        map['customErrorPageUrl'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      statusCode: pulumi.decodeInput(map['statusCode'], pulumi.decodeString),
    );
  }
}

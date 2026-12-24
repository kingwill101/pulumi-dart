// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Custom error of an application gateway.
class const ApplicationGatewayCustomErrorResponse({
  /// Error page URL of the application gateway custom error.
  final pulumi.Input<String?>? customErrorPageUrl,

  /// Status code of the application gateway custom error.
  final pulumi.Input<String?>? statusCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customErrorPageUrl': ?customErrorPageUrl,
      'statusCode': ?statusCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customErrorPageUrl: pulumi.decodeOptionalInput(
        map['customErrorPageUrl'],
        pulumi.decodeString,
      ),
      statusCode: pulumi.decodeOptionalInput(
        map['statusCode'],
        pulumi.decodeString,
      ),
    );
  }
}

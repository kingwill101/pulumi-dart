// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LoadBalancerPoolSetFixedResponse({
  /// The http 'Content-Type' header to include in the response.
  final pulumi.Input<String?>? contentType,

  /// The http 'Location' header to include in the response.
  final pulumi.Input<String?>? location,

  /// Text to include as the http body.
  final pulumi.Input<String?>? messageBody,

  /// The http status code to respond with.
  final pulumi.Input<int?>? statusCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentType': ?contentType,
      'location': ?location,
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
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      messageBody: pulumi.decodeOptionalInput(
        map['messageBody'],
        pulumi.decodeString,
      ),
      statusCode: pulumi.decodeOptionalInput(
        map['statusCode'],
        pulumi.decodeInt,
      ),
    );
  }
}

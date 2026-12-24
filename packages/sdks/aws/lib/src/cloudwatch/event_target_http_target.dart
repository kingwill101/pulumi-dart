// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EventTargetHttpTarget({
  /// Enables you to specify HTTP headers to add to the request.
  final pulumi.Input<Map<String, String>?>? headerParameters,

  /// The list of values that correspond sequentially to any path variables in your endpoint ARN (for example `arn:aws:execute-api:us-east-1:123456:myapi/*/POST/pets/*`).
  final pulumi.Input<List<String>?>? pathParameterValues,

  /// Represents keys/values of query string parameters that are appended to the invoked endpoint.
  final pulumi.Input<Map<String, String>?>? queryStringParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'headerParameters': ?headerParameters,
      'pathParameterValues': ?pathParameterValues,
      'queryStringParameters': ?queryStringParameters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      headerParameters: pulumi.decodeOptionalInput(
        map['headerParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      pathParameterValues: pulumi.decodeOptionalInput(
        map['pathParameterValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      queryStringParameters: pulumi.decodeOptionalInput(
        map['queryStringParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

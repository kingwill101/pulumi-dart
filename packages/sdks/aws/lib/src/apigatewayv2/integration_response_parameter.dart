// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IntegrationResponseParameter({
  /// Key-value map. The key of this map identifies the location of the request parameter to change, and how to change it. The corresponding value specifies the new data for the parameter. See the [Amazon API Gateway Developer Guide](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-parameter-mapping.html) for details.
  required final pulumi.Input<Map<String, String>> mappings,

  /// HTTP status code in the range 200-599.
  required final pulumi.Input<String> statusCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mappings': mappings, 'statusCode': statusCode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mappings: pulumi.decodeInput(
        map['mappings'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      statusCode: pulumi.decodeInput(map['statusCode'], pulumi.decodeString),
    );
  }
}

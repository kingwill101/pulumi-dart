// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RouteRequestParameter({
  /// Request parameter key. This is a [request data mapping parameter](https://docs.aws.amazon.com/apigateway/latest/developerguide/websocket-api-data-mapping.html#websocket-mapping-request-parameters).
  required final pulumi.Input<String> requestParameterKey,

  /// Whether the parameter is required.
  required final pulumi.Input<bool> required,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requestParameterKey': requestParameterKey,
      'required': required,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requestParameterKey: pulumi.decodeInput(
        map['requestParameterKey'],
        pulumi.decodeString,
      ),
      required: pulumi.decodeInput(map['required'], pulumi.decodeBool),
    );
  }
}

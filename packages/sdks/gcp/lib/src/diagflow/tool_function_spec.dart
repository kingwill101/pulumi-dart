// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ToolFunctionSpec({
  /// Optional. The JSON schema is encapsulated in a [google.protobuf.Struct](https://protobuf.dev/reference/protobuf/google.protobuf/#struct) to describe the input of the function.
  /// This input is a JSON object that contains the function's parameters as properties of the object.
  final pulumi.Input<String?>? inputSchema,

  /// Optional. The method type of the function. If not specified, the default value is GET.
  /// Possible values are: `GET`, `POST`, `PUT`, `DELETE`, `PATCH`.
  final pulumi.Input<String?>? methodType,

  /// Optional. The JSON schema is encapsulated in a [google.protobuf.Struct](https://protobuf.dev/reference/protobuf/google.protobuf/#struct) to describe the output of the function.
  /// This output is a JSON object that contains the function's parameters as properties of the object.
  final pulumi.Input<String?>? outputSchema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputSchema': ?inputSchema,
      'methodType': ?methodType,
      'outputSchema': ?outputSchema,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputSchema: pulumi.decodeOptionalInput(
        map['inputSchema'],
        pulumi.decodeString,
      ),
      methodType: pulumi.decodeOptionalInput(
        map['methodType'],
        pulumi.decodeString,
      ),
      outputSchema: pulumi.decodeOptionalInput(
        map['outputSchema'],
        pulumi.decodeString,
      ),
    );
  }
}

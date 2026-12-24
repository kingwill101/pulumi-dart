// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApiShieldOperationSchemasUploaded({
  /// OpenAPI parameter objects describing path, query, header, or cookie parameters.
  final pulumi.Input<List<Map<String, String>>?>? parameters,

  /// OpenAPI request body object describing the expected request payload.
  final pulumi.Input<Map<String, String>?>? requestBody,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameters': ?parameters,
      'requestBody': ?requestBody,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeMap(value, pulumi.decodeString),
        ),
      ),
      requestBody: pulumi.decodeOptionalInput(
        map['requestBody'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

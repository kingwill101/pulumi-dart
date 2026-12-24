// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetApiShieldOperationSchemasUploaded({
  /// OpenAPI parameter objects describing path, query, header, or cookie parameters.
  required final pulumi.Input<List<Map<String, String>>> parameters,

  /// OpenAPI request body object describing the expected request payload.
  required final pulumi.Input<Map<String, String>> requestBody,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameters': parameters,
      'requestBody': requestBody,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameters: pulumi.decodeInput(
        map['parameters'],
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeMap(value, pulumi.decodeString),
        ),
      ),
      requestBody: pulumi.decodeInput(
        map['requestBody'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

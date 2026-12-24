// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApiShieldOperationFeaturesParameterSchemasParameterSchemas({
  /// An array containing the learned parameter schemas.
  final pulumi.Input<List<String>?>? parameters,

  /// An empty response object. This field is required to yield a valid operation schema.
  final pulumi.Input<String?>? responses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parameters': ?parameters,
      'responses': ?responses,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      responses: pulumi.decodeOptionalInput(
        map['responses'],
        pulumi.decodeString,
      ),
    );
  }
}

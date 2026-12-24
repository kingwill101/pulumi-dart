// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetApiShieldOperationsResultFeaturesParameterSchemasParameterSchemas({
  /// An array containing the learned parameter schemas.
  required final pulumi.Input<List<String>> parameters,

  /// An empty response object. This field is required to yield a valid operation schema.
  required final pulumi.Input<String> responses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'parameters': parameters, 'responses': responses};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parameters: pulumi.decodeInput(
        map['parameters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      responses: pulumi.decodeInput(map['responses'], pulumi.decodeString),
    );
  }
}

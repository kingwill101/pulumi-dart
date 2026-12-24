// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Column transformer parameters.
class const ColumnTransformerResponse({
  /// Fields to apply transformer logic on.
  final pulumi.Input<List<String>?>? fields,

  /// Different properties to be passed to transformer.
  /// Input expected is dictionary of key,value pairs in JSON format.
  final pulumi.Input<dynamic>? parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fields': ?fields, 'parameters': ?parameters};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fields: pulumi.decodeOptionalInput(
        map['fields'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => value,
      ),
    );
  }
}

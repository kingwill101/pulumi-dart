// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'expr_response.dart';

/// An individual name-value pair that defines a custom source property.
class const GoogleCloudSecuritycenterV1PropertyResponse({
  /// Name of the property for the custom output.
  required final pulumi.Input<String> name,

  /// The CEL expression for the custom output. A resource property can be specified to return the value of the property or a text string enclosed in quotation marks.
  required final pulumi.Input<ExprResponse> valueExpression,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'valueExpression':
          pulumi.Input.mapInputValue<ExprResponse, Map<String, dynamic>>(
            valueExpression,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      valueExpression: pulumi.decodeObjectInput(
        map['valueExpression'],
        ExprResponse.fromMap,
      ),
    );
  }
}

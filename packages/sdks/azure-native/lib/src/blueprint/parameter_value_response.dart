// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secret_value_reference_response.dart';

/// Value for the specified parameter. Can be either 'value' or 'reference' but not both.
class const ParameterValueResponse({
  /// Parameter value as reference type.
  final pulumi.Input<SecretValueReferenceResponse?>? reference,

  /// Parameter value. Any valid JSON value is allowed including objects, arrays, strings, numbers and booleans.
  final pulumi.Input<dynamic>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'reference':
          ?pulumi.Input.mapOptionalInputValue<
            SecretValueReferenceResponse,
            Map<String, dynamic>
          >(reference, (value) => value.toMap()),
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      reference: pulumi.decodeOptionalObjectInput(
        map['reference'],
        SecretValueReferenceResponse.fromMap,
      ),
      value: pulumi.decodeOptionalInput(map['value'], (value) => value),
    );
  }
}

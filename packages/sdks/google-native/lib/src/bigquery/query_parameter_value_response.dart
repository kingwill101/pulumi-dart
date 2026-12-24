// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const QueryParameterValueResponse({
  /// [Optional] The array values, if this is an array type.
  required final pulumi.Input<List<QueryParameterValueResponse>> arrayValues,

  /// [Optional] The struct field values, in order of the struct type's declaration.
  required final pulumi.Input<Map<String, String>> structValues,

  /// [Optional] The value of this value, if a simple scalar type.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arrayValues':
          pulumi.Input.mapInputValue<
            List<QueryParameterValueResponse>,
            List<Map<String, dynamic>>
          >(
            arrayValues,
            (value) =>
                pulumi.Input.encodeList<
                  QueryParameterValueResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'structValues': structValues,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arrayValues: pulumi.decodeInput(
        map['arrayValues'],
        (value) =>
            pulumi.decodeObjectList(value, QueryParameterValueResponse.fromMap),
      ),
      structValues: pulumi.decodeInput(
        map['structValues'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}

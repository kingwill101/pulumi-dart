// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const QueryParameterValue({
  /// [Optional] The array values, if this is an array type.
  final pulumi.Input<List<QueryParameterValue>?>? arrayValues,

  /// [Optional] The struct field values, in order of the struct type's declaration.
  final pulumi.Input<Map<String, String>?>? structValues,

  /// [Optional] The value of this value, if a simple scalar type.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arrayValues':
          ?pulumi.Input.mapOptionalInputValue<
            List<QueryParameterValue>,
            List<Map<String, dynamic>>
          >(
            arrayValues,
            (value) =>
                pulumi.Input.encodeList<
                  QueryParameterValue,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'structValues': ?structValues,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arrayValues: pulumi.decodeOptionalInput(
        map['arrayValues'],
        (value) => pulumi.decodeObjectList(value, QueryParameterValue.fromMap),
      ),
      structValues: pulumi.decodeOptionalInput(
        map['structValues'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}

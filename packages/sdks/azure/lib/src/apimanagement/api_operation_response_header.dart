// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_operation_response_header_example.dart';

class const ApiOperationResponseHeader({
  /// The default value for this Header.
  final pulumi.Input<String?>? defaultValue,

  /// A description of this Header.
  final pulumi.Input<String?>? description,

  /// One or more `example` blocks as defined above.
  final pulumi.Input<List<ApiOperationResponseHeaderExample>?>? examples,

  /// The Name of this Header.
  required final pulumi.Input<String> name,

  /// Is this Header Required?
  required final pulumi.Input<bool> required,

  /// The name of the Schema.
  final pulumi.Input<String?>? schemaId,

  /// The Type of this Header, such as a `string`.
  required final pulumi.Input<String> type,

  /// The type name defined by the Schema.
  final pulumi.Input<String?>? typeName,

  /// One or more acceptable values for this Header.
  final pulumi.Input<List<String>?>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultValue': ?defaultValue,
      'description': ?description,
      'examples':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApiOperationResponseHeaderExample>,
            List<Map<String, dynamic>>
          >(
            examples,
            (value) =>
                pulumi.Input.encodeList<
                  ApiOperationResponseHeaderExample,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'required': required,
      'schemaId': ?schemaId,
      'type': type,
      'typeName': ?typeName,
      'values': ?values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultValue: pulumi.decodeOptionalInput(
        map['defaultValue'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      examples: pulumi.decodeOptionalInput(
        map['examples'],
        (value) => pulumi.decodeObjectList(
          value,
          ApiOperationResponseHeaderExample.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      required: pulumi.decodeInput(map['required'], pulumi.decodeBool),
      schemaId: pulumi.decodeOptionalInput(
        map['schemaId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      typeName: pulumi.decodeOptionalInput(
        map['typeName'],
        pulumi.decodeString,
      ),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

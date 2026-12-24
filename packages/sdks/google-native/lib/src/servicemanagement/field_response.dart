// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'option_response.dart';

/// A single field of a message type.
class const FieldResponse({
  /// The field cardinality.
  required final pulumi.Input<String> cardinality,

  /// The string value of the default value of this field. Proto2 syntax only.
  required final pulumi.Input<String> defaultValue,

  /// The field JSON name.
  required final pulumi.Input<String> jsonName,

  /// The field type.
  required final pulumi.Input<String> kind,

  /// The field name.
  required final pulumi.Input<String> name,

  /// The field number.
  required final pulumi.Input<int> number,

  /// The index of the field type in `Type.oneofs`, for message or enumeration types. The first type has index 1; zero means the type is not in the list.
  required final pulumi.Input<int> oneofIndex,

  /// The protocol buffer options.
  required final pulumi.Input<List<OptionResponse>> options,

  /// Whether to use alternative packed wire representation.
  required final pulumi.Input<bool> packed,

  /// The field type URL, without the scheme, for message or enumeration types. Example: `"type.googleapis.com/google.protobuf.Timestamp"`.
  required final pulumi.Input<String> typeUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cardinality': cardinality,
      'defaultValue': defaultValue,
      'jsonName': jsonName,
      'kind': kind,
      'name': name,
      'number': number,
      'oneofIndex': oneofIndex,
      'options':
          pulumi.Input.mapInputValue<
            List<OptionResponse>,
            List<Map<String, dynamic>>
          >(
            options,
            (value) =>
                pulumi.Input.encodeList<OptionResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'packed': packed,
      'typeUrl': typeUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cardinality: pulumi.decodeInput(map['cardinality'], pulumi.decodeString),
      defaultValue: pulumi.decodeInput(
        map['defaultValue'],
        pulumi.decodeString,
      ),
      jsonName: pulumi.decodeInput(map['jsonName'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      number: pulumi.decodeInput(map['number'], pulumi.decodeInt),
      oneofIndex: pulumi.decodeInput(map['oneofIndex'], pulumi.decodeInt),
      options: pulumi.decodeInput(
        map['options'],
        (value) => pulumi.decodeObjectList(value, OptionResponse.fromMap),
      ),
      packed: pulumi.decodeInput(map['packed'], pulumi.decodeBool),
      typeUrl: pulumi.decodeInput(map['typeUrl'], pulumi.decodeString),
    );
  }
}

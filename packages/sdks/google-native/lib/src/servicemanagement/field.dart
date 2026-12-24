// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'field_cardinality.dart';
import 'field_kind.dart';
import 'option.dart';

/// A single field of a message type.
class const Field({
  /// The field cardinality.
  final pulumi.Input<FieldCardinality?>? cardinality,

  /// The string value of the default value of this field. Proto2 syntax only.
  final pulumi.Input<String?>? defaultValue,

  /// The field JSON name.
  final pulumi.Input<String?>? jsonName,

  /// The field type.
  final pulumi.Input<FieldKind?>? kind,

  /// The field name.
  final pulumi.Input<String?>? name,

  /// The field number.
  final pulumi.Input<int?>? number,

  /// The index of the field type in `Type.oneofs`, for message or enumeration types. The first type has index 1; zero means the type is not in the list.
  final pulumi.Input<int?>? oneofIndex,

  /// The protocol buffer options.
  final pulumi.Input<List<Option>?>? options,

  /// Whether to use alternative packed wire representation.
  final pulumi.Input<bool?>? packed,

  /// The field type URL, without the scheme, for message or enumeration types. Example: `"type.googleapis.com/google.protobuf.Timestamp"`.
  final pulumi.Input<String?>? typeUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cardinality':
          ?pulumi.Input.mapOptionalInputValue<FieldCardinality, String>(
            cardinality,
            (value) => value.wireValue,
          ),
      'defaultValue': ?defaultValue,
      'jsonName': ?jsonName,
      'kind': ?pulumi.Input.mapOptionalInputValue<FieldKind, String>(
        kind,
        (value) => value.wireValue,
      ),
      'name': ?name,
      'number': ?number,
      'oneofIndex': ?oneofIndex,
      'options':
          ?pulumi.Input.mapOptionalInputValue<
            List<Option>,
            List<Map<String, dynamic>>
          >(
            options,
            (value) => pulumi.Input.encodeList<Option, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'packed': ?packed,
      'typeUrl': ?typeUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cardinality: pulumi.decodeEnumOptionalInput(
        map['cardinality'],
        FieldCardinality.fromValue,
      ),
      defaultValue: pulumi.decodeOptionalInput(
        map['defaultValue'],
        pulumi.decodeString,
      ),
      jsonName: pulumi.decodeOptionalInput(
        map['jsonName'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeEnumOptionalInput(map['kind'], FieldKind.fromValue),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      number: pulumi.decodeOptionalInput(map['number'], pulumi.decodeInt),
      oneofIndex: pulumi.decodeOptionalInput(
        map['oneofIndex'],
        pulumi.decodeInt,
      ),
      options: pulumi.decodeOptionalInput(
        map['options'],
        (value) => pulumi.decodeObjectList(value, Option.fromMap),
      ),
      packed: pulumi.decodeOptionalInput(map['packed'], pulumi.decodeBool),
      typeUrl: pulumi.decodeOptionalInput(map['typeUrl'], pulumi.decodeString),
    );
  }
}

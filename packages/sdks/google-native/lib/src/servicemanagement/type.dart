// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'field.dart';
import 'option.dart';
import 'source_context.dart';
import 'type_syntax.dart';

/// A protocol buffer message type.
class const Type({
  /// The source edition string, only valid when syntax is SYNTAX_EDITIONS.
  final pulumi.Input<String?>? edition,

  /// The list of fields.
  final pulumi.Input<List<Field>?>? fields,

  /// The fully qualified message name.
  final pulumi.Input<String?>? name,

  /// The list of types appearing in `oneof` definitions in this type.
  final pulumi.Input<List<String>?>? oneofs,

  /// The protocol buffer options.
  final pulumi.Input<List<Option>?>? options,

  /// The source context.
  final pulumi.Input<SourceContext?>? sourceContext,

  /// The source syntax.
  final pulumi.Input<TypeSyntax?>? syntax,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'edition': ?edition,
      'fields':
          ?pulumi.Input.mapOptionalInputValue<
            List<Field>,
            List<Map<String, dynamic>>
          >(
            fields,
            (value) => pulumi.Input.encodeList<Field, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'name': ?name,
      'oneofs': ?oneofs,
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
      'sourceContext':
          ?pulumi.Input.mapOptionalInputValue<
            SourceContext,
            Map<String, dynamic>
          >(sourceContext, (value) => value.toMap()),
      'syntax': ?pulumi.Input.mapOptionalInputValue<TypeSyntax, String>(
        syntax,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      edition: pulumi.decodeOptionalInput(map['edition'], pulumi.decodeString),
      fields: pulumi.decodeOptionalInput(
        map['fields'],
        (value) => pulumi.decodeObjectList(value, Field.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      oneofs: pulumi.decodeOptionalInput(
        map['oneofs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      options: pulumi.decodeOptionalInput(
        map['options'],
        (value) => pulumi.decodeObjectList(value, Option.fromMap),
      ),
      sourceContext: pulumi.decodeOptionalObjectInput(
        map['sourceContext'],
        SourceContext.fromMap,
      ),
      syntax: pulumi.decodeEnumOptionalInput(
        map['syntax'],
        TypeSyntax.fromValue,
      ),
    );
  }
}

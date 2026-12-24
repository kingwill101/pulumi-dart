// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enum_syntax.dart';
import 'enum_value.dart';
import 'option.dart';
import 'source_context.dart';

/// Enum type definition.
class const Enum({
  /// The source edition string, only valid when syntax is SYNTAX_EDITIONS.
  final pulumi.Input<String?>? edition,

  /// Enum value definitions.
  final pulumi.Input<List<EnumValue>?>? enumvalue,

  /// Enum type name.
  final pulumi.Input<String?>? name,

  /// Protocol buffer options.
  final pulumi.Input<List<Option>?>? options,

  /// The source context.
  final pulumi.Input<SourceContext?>? sourceContext,

  /// The source syntax.
  final pulumi.Input<EnumSyntax?>? syntax,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'edition': ?edition,
      'enumvalue':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnumValue>,
            List<Map<String, dynamic>>
          >(
            enumvalue,
            (value) => pulumi.Input.encodeList<EnumValue, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'name': ?name,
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
      'syntax': ?pulumi.Input.mapOptionalInputValue<EnumSyntax, String>(
        syntax,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      edition: pulumi.decodeOptionalInput(map['edition'], pulumi.decodeString),
      enumvalue: pulumi.decodeOptionalInput(
        map['enumvalue'],
        (value) => pulumi.decodeObjectList(value, EnumValue.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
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
        EnumSyntax.fromValue,
      ),
    );
  }
}

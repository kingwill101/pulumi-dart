// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enum_value_response.dart';
import 'option_response.dart';
import 'source_context_response.dart';

/// Enum type definition.
class const EnumResponse({
  /// The source edition string, only valid when syntax is SYNTAX_EDITIONS.
  required final pulumi.Input<String> edition,

  /// Enum value definitions.
  required final pulumi.Input<List<EnumValueResponse>> enumvalue,

  /// Enum type name.
  required final pulumi.Input<String> name,

  /// Protocol buffer options.
  required final pulumi.Input<List<OptionResponse>> options,

  /// The source context.
  required final pulumi.Input<SourceContextResponse> sourceContext,

  /// The source syntax.
  required final pulumi.Input<String> syntax,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'edition': edition,
      'enumvalue':
          pulumi.Input.mapInputValue<
            List<EnumValueResponse>,
            List<Map<String, dynamic>>
          >(
            enumvalue,
            (value) =>
                pulumi.Input.encodeList<
                  EnumValueResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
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
      'sourceContext':
          pulumi.Input.mapInputValue<
            SourceContextResponse,
            Map<String, dynamic>
          >(sourceContext, (value) => value.toMap()),
      'syntax': syntax,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      edition: pulumi.decodeInput(map['edition'], pulumi.decodeString),
      enumvalue: pulumi.decodeInput(
        map['enumvalue'],
        (value) => pulumi.decodeObjectList(value, EnumValueResponse.fromMap),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      options: pulumi.decodeInput(
        map['options'],
        (value) => pulumi.decodeObjectList(value, OptionResponse.fromMap),
      ),
      sourceContext: pulumi.decodeObjectInput(
        map['sourceContext'],
        SourceContextResponse.fromMap,
      ),
      syntax: pulumi.decodeInput(map['syntax'], pulumi.decodeString),
    );
  }
}

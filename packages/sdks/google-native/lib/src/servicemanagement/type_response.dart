// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'field_response.dart';
import 'option_response.dart';
import 'source_context_response.dart';

/// A protocol buffer message type.
class const TypeResponse({
  /// The source edition string, only valid when syntax is SYNTAX_EDITIONS.
  required final pulumi.Input<String> edition,

  /// The list of fields.
  required final pulumi.Input<List<FieldResponse>> fields,

  /// The fully qualified message name.
  required final pulumi.Input<String> name,

  /// The list of types appearing in `oneof` definitions in this type.
  required final pulumi.Input<List<String>> oneofs,

  /// The protocol buffer options.
  required final pulumi.Input<List<OptionResponse>> options,

  /// The source context.
  required final pulumi.Input<SourceContextResponse> sourceContext,

  /// The source syntax.
  required final pulumi.Input<String> syntax,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'edition': edition,
      'fields':
          pulumi.Input.mapInputValue<
            List<FieldResponse>,
            List<Map<String, dynamic>>
          >(
            fields,
            (value) =>
                pulumi.Input.encodeList<FieldResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'name': name,
      'oneofs': oneofs,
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
      fields: pulumi.decodeInput(
        map['fields'],
        (value) => pulumi.decodeObjectList(value, FieldResponse.fromMap),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      oneofs: pulumi.decodeInput(
        map['oneofs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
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

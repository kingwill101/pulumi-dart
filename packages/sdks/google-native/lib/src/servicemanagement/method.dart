// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'method_syntax.dart';
import 'option.dart';

/// Method represents a method of an API interface.
class const Method({
  /// The simple name of this method.
  final pulumi.Input<String?>? name,

  /// Any metadata attached to the method.
  final pulumi.Input<List<Option>?>? options,

  /// If true, the request is streamed.
  final pulumi.Input<bool?>? requestStreaming,

  /// A URL of the input message type.
  final pulumi.Input<String?>? requestTypeUrl,

  /// If true, the response is streamed.
  final pulumi.Input<bool?>? responseStreaming,

  /// The URL of the output message type.
  final pulumi.Input<String?>? responseTypeUrl,

  /// The source syntax of this method.
  final pulumi.Input<MethodSyntax?>? syntax,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      'requestStreaming': ?requestStreaming,
      'requestTypeUrl': ?requestTypeUrl,
      'responseStreaming': ?responseStreaming,
      'responseTypeUrl': ?responseTypeUrl,
      'syntax': ?pulumi.Input.mapOptionalInputValue<MethodSyntax, String>(
        syntax,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      options: pulumi.decodeOptionalInput(
        map['options'],
        (value) => pulumi.decodeObjectList(value, Option.fromMap),
      ),
      requestStreaming: pulumi.decodeOptionalInput(
        map['requestStreaming'],
        pulumi.decodeBool,
      ),
      requestTypeUrl: pulumi.decodeOptionalInput(
        map['requestTypeUrl'],
        pulumi.decodeString,
      ),
      responseStreaming: pulumi.decodeOptionalInput(
        map['responseStreaming'],
        pulumi.decodeBool,
      ),
      responseTypeUrl: pulumi.decodeOptionalInput(
        map['responseTypeUrl'],
        pulumi.decodeString,
      ),
      syntax: pulumi.decodeEnumOptionalInput(
        map['syntax'],
        MethodSyntax.fromValue,
      ),
    );
  }
}

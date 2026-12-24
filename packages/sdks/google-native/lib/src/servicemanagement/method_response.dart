// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'option_response.dart';

/// Method represents a method of an API interface.
class const MethodResponse({
  /// The simple name of this method.
  required final pulumi.Input<String> name,

  /// Any metadata attached to the method.
  required final pulumi.Input<List<OptionResponse>> options,

  /// If true, the request is streamed.
  required final pulumi.Input<bool> requestStreaming,

  /// A URL of the input message type.
  required final pulumi.Input<String> requestTypeUrl,

  /// If true, the response is streamed.
  required final pulumi.Input<bool> responseStreaming,

  /// The URL of the output message type.
  required final pulumi.Input<String> responseTypeUrl,

  /// The source syntax of this method.
  required final pulumi.Input<String> syntax,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      'requestStreaming': requestStreaming,
      'requestTypeUrl': requestTypeUrl,
      'responseStreaming': responseStreaming,
      'responseTypeUrl': responseTypeUrl,
      'syntax': syntax,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      options: pulumi.decodeInput(
        map['options'],
        (value) => pulumi.decodeObjectList(value, OptionResponse.fromMap),
      ),
      requestStreaming: pulumi.decodeInput(
        map['requestStreaming'],
        pulumi.decodeBool,
      ),
      requestTypeUrl: pulumi.decodeInput(
        map['requestTypeUrl'],
        pulumi.decodeString,
      ),
      responseStreaming: pulumi.decodeInput(
        map['responseStreaming'],
        pulumi.decodeBool,
      ),
      responseTypeUrl: pulumi.decodeInput(
        map['responseTypeUrl'],
        pulumi.decodeString,
      ),
      syntax: pulumi.decodeInput(map['syntax'], pulumi.decodeString),
    );
  }
}

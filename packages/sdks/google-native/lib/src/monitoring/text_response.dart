// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'text_style_response.dart';

/// A widget that displays textual content.
class const TextResponse({
  /// The text content to be displayed.
  required final pulumi.Input<String> content,

  /// How the text content is formatted.
  required final pulumi.Input<String> format,

  /// How the text is styled
  required final pulumi.Input<TextStyleResponse> style,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': content,
      'format': format,
      'style':
          pulumi.Input.mapInputValue<TextStyleResponse, Map<String, dynamic>>(
            style,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeInput(map['content'], pulumi.decodeString),
      format: pulumi.decodeInput(map['format'], pulumi.decodeString),
      style: pulumi.decodeObjectInput(map['style'], TextStyleResponse.fromMap),
    );
  }
}

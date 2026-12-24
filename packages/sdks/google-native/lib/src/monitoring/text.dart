// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'text_format.dart';
import 'text_style.dart';

/// A widget that displays textual content.
class const Text({
  /// The text content to be displayed.
  final pulumi.Input<String?>? content,

  /// How the text content is formatted.
  final pulumi.Input<TextFormat?>? format,

  /// How the text is styled
  final pulumi.Input<TextStyle?>? style,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': ?content,
      'format': ?pulumi.Input.mapOptionalInputValue<TextFormat, String>(
        format,
        (value) => value.wireValue,
      ),
      'style':
          ?pulumi.Input.mapOptionalInputValue<TextStyle, Map<String, dynamic>>(
            style,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      format: pulumi.decodeEnumOptionalInput(
        map['format'],
        TextFormat.fromValue,
      ),
      style: pulumi.decodeOptionalObjectInput(map['style'], TextStyle.fromMap),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'text_style_font_size.dart';
import 'text_style_horizontal_alignment.dart';
import 'text_style_padding.dart';
import 'text_style_pointer_location.dart';
import 'text_style_vertical_alignment.dart';

/// Properties that determine how the title and content are styled
class const TextStyle({
  /// The background color as a hex string. "#RRGGBB" or "#RGB"
  final pulumi.Input<String?>? backgroundColor,

  /// Font sizes for both the title and content. The title will still be larger relative to the content.
  final pulumi.Input<TextStyleFontSize?>? fontSize,

  /// The horizontal alignment of both the title and content
  final pulumi.Input<TextStyleHorizontalAlignment?>? horizontalAlignment,

  /// The amount of padding around the widget
  final pulumi.Input<TextStylePadding?>? padding,

  /// The pointer location for this widget (also sometimes called a "tail")
  final pulumi.Input<TextStylePointerLocation?>? pointerLocation,

  /// The text color as a hex string. "#RRGGBB" or "#RGB"
  final pulumi.Input<String?>? textColor,

  /// The vertical alignment of both the title and content
  final pulumi.Input<TextStyleVerticalAlignment?>? verticalAlignment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backgroundColor': ?backgroundColor,
      'fontSize':
          ?pulumi.Input.mapOptionalInputValue<TextStyleFontSize, String>(
            fontSize,
            (value) => value.wireValue,
          ),
      'horizontalAlignment':
          ?pulumi.Input.mapOptionalInputValue<
            TextStyleHorizontalAlignment,
            String
          >(horizontalAlignment, (value) => value.wireValue),
      'padding': ?pulumi.Input.mapOptionalInputValue<TextStylePadding, String>(
        padding,
        (value) => value.wireValue,
      ),
      'pointerLocation':
          ?pulumi.Input.mapOptionalInputValue<TextStylePointerLocation, String>(
            pointerLocation,
            (value) => value.wireValue,
          ),
      'textColor': ?textColor,
      'verticalAlignment':
          ?pulumi.Input.mapOptionalInputValue<
            TextStyleVerticalAlignment,
            String
          >(verticalAlignment, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backgroundColor: pulumi.decodeOptionalInput(
        map['backgroundColor'],
        pulumi.decodeString,
      ),
      fontSize: pulumi.decodeEnumOptionalInput(
        map['fontSize'],
        TextStyleFontSize.fromValue,
      ),
      horizontalAlignment: pulumi.decodeEnumOptionalInput(
        map['horizontalAlignment'],
        TextStyleHorizontalAlignment.fromValue,
      ),
      padding: pulumi.decodeEnumOptionalInput(
        map['padding'],
        TextStylePadding.fromValue,
      ),
      pointerLocation: pulumi.decodeEnumOptionalInput(
        map['pointerLocation'],
        TextStylePointerLocation.fromValue,
      ),
      textColor: pulumi.decodeOptionalInput(
        map['textColor'],
        pulumi.decodeString,
      ),
      verticalAlignment: pulumi.decodeEnumOptionalInput(
        map['verticalAlignment'],
        TextStyleVerticalAlignment.fromValue,
      ),
    );
  }
}

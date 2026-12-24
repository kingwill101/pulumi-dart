// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_type_color.dart';

/// Font and other text style attributes.
class const GoogleCloudDocumentaiV1DocumentPageTokenStyleInfo({
  /// Color of the background.
  final pulumi.Input<GoogleTypeColor?>? backgroundColor,

  /// Whether the text is bold (equivalent to font_weight is at least `700`).
  final pulumi.Input<bool?>? bold,

  /// Font size in points (`1` point is `¹⁄₇₂` inches).
  final pulumi.Input<int?>? fontSize,

  /// Name or style of the font.
  final pulumi.Input<String?>? fontType,

  /// TrueType weight on a scale `100` (thin) to `1000` (ultra-heavy). Normal is `400`, bold is `700`.
  final pulumi.Input<int?>? fontWeight,

  /// Whether the text is handwritten.
  final pulumi.Input<bool?>? handwritten,

  /// Whether the text is italic.
  final pulumi.Input<bool?>? italic,

  /// Letter spacing in points.
  final pulumi.Input<double?>? letterSpacing,

  /// Font size in pixels, equal to _unrounded font_size_ * _resolution_ ÷ `72.0`.
  final pulumi.Input<double?>? pixelFontSize,

  /// Whether the text is in small caps.
  final pulumi.Input<bool?>? smallcaps,

  /// Whether the text is strikethrough.
  final pulumi.Input<bool?>? strikeout,

  /// Whether the text is a subscript.
  final pulumi.Input<bool?>? subscript,

  /// Whether the text is a superscript.
  final pulumi.Input<bool?>? superscript,

  /// Color of the text.
  final pulumi.Input<GoogleTypeColor?>? textColor,

  /// Whether the text is underlined.
  final pulumi.Input<bool?>? underlined,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backgroundColor':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleTypeColor,
            Map<String, dynamic>
          >(backgroundColor, (value) => value.toMap()),
      'bold': ?bold,
      'fontSize': ?fontSize,
      'fontType': ?fontType,
      'fontWeight': ?fontWeight,
      'handwritten': ?handwritten,
      'italic': ?italic,
      'letterSpacing': ?letterSpacing,
      'pixelFontSize': ?pixelFontSize,
      'smallcaps': ?smallcaps,
      'strikeout': ?strikeout,
      'subscript': ?subscript,
      'superscript': ?superscript,
      'textColor':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleTypeColor,
            Map<String, dynamic>
          >(textColor, (value) => value.toMap()),
      'underlined': ?underlined,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backgroundColor: pulumi.decodeOptionalObjectInput(
        map['backgroundColor'],
        GoogleTypeColor.fromMap,
      ),
      bold: pulumi.decodeOptionalInput(map['bold'], pulumi.decodeBool),
      fontSize: pulumi.decodeOptionalInput(map['fontSize'], pulumi.decodeInt),
      fontType: pulumi.decodeOptionalInput(
        map['fontType'],
        pulumi.decodeString,
      ),
      fontWeight: pulumi.decodeOptionalInput(
        map['fontWeight'],
        pulumi.decodeInt,
      ),
      handwritten: pulumi.decodeOptionalInput(
        map['handwritten'],
        pulumi.decodeBool,
      ),
      italic: pulumi.decodeOptionalInput(map['italic'], pulumi.decodeBool),
      letterSpacing: pulumi.decodeOptionalInput(
        map['letterSpacing'],
        pulumi.decodeNumber,
      ),
      pixelFontSize: pulumi.decodeOptionalInput(
        map['pixelFontSize'],
        pulumi.decodeNumber,
      ),
      smallcaps: pulumi.decodeOptionalInput(
        map['smallcaps'],
        pulumi.decodeBool,
      ),
      strikeout: pulumi.decodeOptionalInput(
        map['strikeout'],
        pulumi.decodeBool,
      ),
      subscript: pulumi.decodeOptionalInput(
        map['subscript'],
        pulumi.decodeBool,
      ),
      superscript: pulumi.decodeOptionalInput(
        map['superscript'],
        pulumi.decodeBool,
      ),
      textColor: pulumi.decodeOptionalObjectInput(
        map['textColor'],
        GoogleTypeColor.fromMap,
      ),
      underlined: pulumi.decodeOptionalInput(
        map['underlined'],
        pulumi.decodeBool,
      ),
    );
  }
}

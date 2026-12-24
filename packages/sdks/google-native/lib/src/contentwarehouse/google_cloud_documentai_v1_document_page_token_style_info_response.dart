// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_type_color_response.dart';

/// Font and other text style attributes.
class const GoogleCloudDocumentaiV1DocumentPageTokenStyleInfoResponse({
  /// Color of the background.
  required final pulumi.Input<GoogleTypeColorResponse> backgroundColor,

  /// Whether the text is bold (equivalent to font_weight is at least `700`).
  required final pulumi.Input<bool> bold,

  /// Font size in points (`1` point is `¹⁄₇₂` inches).
  required final pulumi.Input<int> fontSize,

  /// Name or style of the font.
  required final pulumi.Input<String> fontType,

  /// TrueType weight on a scale `100` (thin) to `1000` (ultra-heavy). Normal is `400`, bold is `700`.
  required final pulumi.Input<int> fontWeight,

  /// Whether the text is handwritten.
  required final pulumi.Input<bool> handwritten,

  /// Whether the text is italic.
  required final pulumi.Input<bool> italic,

  /// Letter spacing in points.
  required final pulumi.Input<double> letterSpacing,

  /// Font size in pixels, equal to _unrounded font_size_ * _resolution_ ÷ `72.0`.
  required final pulumi.Input<double> pixelFontSize,

  /// Whether the text is in small caps.
  required final pulumi.Input<bool> smallcaps,

  /// Whether the text is strikethrough.
  required final pulumi.Input<bool> strikeout,

  /// Whether the text is a subscript.
  required final pulumi.Input<bool> subscript,

  /// Whether the text is a superscript.
  required final pulumi.Input<bool> superscript,

  /// Color of the text.
  required final pulumi.Input<GoogleTypeColorResponse> textColor,

  /// Whether the text is underlined.
  required final pulumi.Input<bool> underlined,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backgroundColor':
          pulumi.Input.mapInputValue<
            GoogleTypeColorResponse,
            Map<String, dynamic>
          >(backgroundColor, (value) => value.toMap()),
      'bold': bold,
      'fontSize': fontSize,
      'fontType': fontType,
      'fontWeight': fontWeight,
      'handwritten': handwritten,
      'italic': italic,
      'letterSpacing': letterSpacing,
      'pixelFontSize': pixelFontSize,
      'smallcaps': smallcaps,
      'strikeout': strikeout,
      'subscript': subscript,
      'superscript': superscript,
      'textColor':
          pulumi.Input.mapInputValue<
            GoogleTypeColorResponse,
            Map<String, dynamic>
          >(textColor, (value) => value.toMap()),
      'underlined': underlined,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backgroundColor: pulumi.decodeObjectInput(
        map['backgroundColor'],
        GoogleTypeColorResponse.fromMap,
      ),
      bold: pulumi.decodeInput(map['bold'], pulumi.decodeBool),
      fontSize: pulumi.decodeInput(map['fontSize'], pulumi.decodeInt),
      fontType: pulumi.decodeInput(map['fontType'], pulumi.decodeString),
      fontWeight: pulumi.decodeInput(map['fontWeight'], pulumi.decodeInt),
      handwritten: pulumi.decodeInput(map['handwritten'], pulumi.decodeBool),
      italic: pulumi.decodeInput(map['italic'], pulumi.decodeBool),
      letterSpacing: pulumi.decodeInput(
        map['letterSpacing'],
        pulumi.decodeNumber,
      ),
      pixelFontSize: pulumi.decodeInput(
        map['pixelFontSize'],
        pulumi.decodeNumber,
      ),
      smallcaps: pulumi.decodeInput(map['smallcaps'], pulumi.decodeBool),
      strikeout: pulumi.decodeInput(map['strikeout'], pulumi.decodeBool),
      subscript: pulumi.decodeInput(map['subscript'], pulumi.decodeBool),
      superscript: pulumi.decodeInput(map['superscript'], pulumi.decodeBool),
      textColor: pulumi.decodeObjectInput(
        map['textColor'],
        GoogleTypeColorResponse.fromMap,
      ),
      underlined: pulumi.decodeInput(map['underlined'], pulumi.decodeBool),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_documentai_v1_document_style_font_size.dart';
import 'google_cloud_documentai_v1_document_text_anchor.dart';
import 'google_type_color.dart';

/// Annotation for common text style attributes. This adheres to CSS conventions as much as possible.
class const GoogleCloudDocumentaiV1DocumentStyle({
  /// Text background color.
  final pulumi.Input<GoogleTypeColor?>? backgroundColor,

  /// Text color.
  final pulumi.Input<GoogleTypeColor?>? color,

  /// Font family such as `Arial`, `Times New Roman`. https://www.w3schools.com/cssref/pr_font_font-family.asp
  final pulumi.Input<String?>? fontFamily,

  /// Font size.
  final pulumi.Input<GoogleCloudDocumentaiV1DocumentStyleFontSize?>? fontSize,

  /// [Font weight](https://www.w3schools.com/cssref/pr_font_weight.asp). Possible values are `normal`, `bold`, `bolder`, and `lighter`.
  final pulumi.Input<String?>? fontWeight,

  /// Text anchor indexing into the Document.text.
  final pulumi.Input<GoogleCloudDocumentaiV1DocumentTextAnchor?>? textAnchor,

  /// [Text decoration](https://www.w3schools.com/cssref/pr_text_text-decoration.asp). Follows CSS standard.
  final pulumi.Input<String?>? textDecoration,

  /// [Text style](https://www.w3schools.com/cssref/pr_font_font-style.asp). Possible values are `normal`, `italic`, and `oblique`.
  final pulumi.Input<String?>? textStyle,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backgroundColor':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleTypeColor,
            Map<String, dynamic>
          >(backgroundColor, (value) => value.toMap()),
      'color':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleTypeColor,
            Map<String, dynamic>
          >(color, (value) => value.toMap()),
      'fontFamily': ?fontFamily,
      'fontSize':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDocumentaiV1DocumentStyleFontSize,
            Map<String, dynamic>
          >(fontSize, (value) => value.toMap()),
      'fontWeight': ?fontWeight,
      'textAnchor':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDocumentaiV1DocumentTextAnchor,
            Map<String, dynamic>
          >(textAnchor, (value) => value.toMap()),
      'textDecoration': ?textDecoration,
      'textStyle': ?textStyle,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backgroundColor: pulumi.decodeOptionalObjectInput(
        map['backgroundColor'],
        GoogleTypeColor.fromMap,
      ),
      color: pulumi.decodeOptionalObjectInput(
        map['color'],
        GoogleTypeColor.fromMap,
      ),
      fontFamily: pulumi.decodeOptionalInput(
        map['fontFamily'],
        pulumi.decodeString,
      ),
      fontSize: pulumi.decodeOptionalObjectInput(
        map['fontSize'],
        GoogleCloudDocumentaiV1DocumentStyleFontSize.fromMap,
      ),
      fontWeight: pulumi.decodeOptionalInput(
        map['fontWeight'],
        pulumi.decodeString,
      ),
      textAnchor: pulumi.decodeOptionalObjectInput(
        map['textAnchor'],
        GoogleCloudDocumentaiV1DocumentTextAnchor.fromMap,
      ),
      textDecoration: pulumi.decodeOptionalInput(
        map['textDecoration'],
        pulumi.decodeString,
      ),
      textStyle: pulumi.decodeOptionalInput(
        map['textStyle'],
        pulumi.decodeString,
      ),
    );
  }
}

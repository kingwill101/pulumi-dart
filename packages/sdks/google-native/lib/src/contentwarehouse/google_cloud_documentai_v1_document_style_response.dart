// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_documentai_v1_document_style_font_size_response.dart';
import 'google_cloud_documentai_v1_document_text_anchor_response.dart';
import 'google_type_color_response.dart';

/// Annotation for common text style attributes. This adheres to CSS conventions as much as possible.
class const GoogleCloudDocumentaiV1DocumentStyleResponse({
  /// Text background color.
  required final pulumi.Input<GoogleTypeColorResponse> backgroundColor,

  /// Text color.
  required final pulumi.Input<GoogleTypeColorResponse> color,

  /// Font family such as `Arial`, `Times New Roman`. https://www.w3schools.com/cssref/pr_font_font-family.asp
  required final pulumi.Input<String> fontFamily,

  /// Font size.
  required final pulumi.Input<
    GoogleCloudDocumentaiV1DocumentStyleFontSizeResponse
  >
  fontSize,

  /// [Font weight](https://www.w3schools.com/cssref/pr_font_weight.asp). Possible values are `normal`, `bold`, `bolder`, and `lighter`.
  required final pulumi.Input<String> fontWeight,

  /// Text anchor indexing into the Document.text.
  required final pulumi.Input<GoogleCloudDocumentaiV1DocumentTextAnchorResponse>
  textAnchor,

  /// [Text decoration](https://www.w3schools.com/cssref/pr_text_text-decoration.asp). Follows CSS standard.
  required final pulumi.Input<String> textDecoration,

  /// [Text style](https://www.w3schools.com/cssref/pr_font_font-style.asp). Possible values are `normal`, `italic`, and `oblique`.
  required final pulumi.Input<String> textStyle,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backgroundColor':
          pulumi.Input.mapInputValue<
            GoogleTypeColorResponse,
            Map<String, dynamic>
          >(backgroundColor, (value) => value.toMap()),
      'color':
          pulumi.Input.mapInputValue<
            GoogleTypeColorResponse,
            Map<String, dynamic>
          >(color, (value) => value.toMap()),
      'fontFamily': fontFamily,
      'fontSize':
          pulumi.Input.mapInputValue<
            GoogleCloudDocumentaiV1DocumentStyleFontSizeResponse,
            Map<String, dynamic>
          >(fontSize, (value) => value.toMap()),
      'fontWeight': fontWeight,
      'textAnchor':
          pulumi.Input.mapInputValue<
            GoogleCloudDocumentaiV1DocumentTextAnchorResponse,
            Map<String, dynamic>
          >(textAnchor, (value) => value.toMap()),
      'textDecoration': textDecoration,
      'textStyle': textStyle,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backgroundColor: pulumi.decodeObjectInput(
        map['backgroundColor'],
        GoogleTypeColorResponse.fromMap,
      ),
      color: pulumi.decodeObjectInput(
        map['color'],
        GoogleTypeColorResponse.fromMap,
      ),
      fontFamily: pulumi.decodeInput(map['fontFamily'], pulumi.decodeString),
      fontSize: pulumi.decodeObjectInput(
        map['fontSize'],
        GoogleCloudDocumentaiV1DocumentStyleFontSizeResponse.fromMap,
      ),
      fontWeight: pulumi.decodeInput(map['fontWeight'], pulumi.decodeString),
      textAnchor: pulumi.decodeObjectInput(
        map['textAnchor'],
        GoogleCloudDocumentaiV1DocumentTextAnchorResponse.fromMap,
      ),
      textDecoration: pulumi.decodeInput(
        map['textDecoration'],
        pulumi.decodeString,
      ),
      textStyle: pulumi.decodeInput(map['textStyle'], pulumi.decodeString),
    );
  }
}

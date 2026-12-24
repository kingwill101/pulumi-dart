import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The type of the layout element that is being referenced if any.
enum GoogleCloudDocumentaiV1DocumentPageAnchorPageRefLayoutType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  layoutTypeUnspecified("LAYOUT_TYPE_UNSPECIFIED"),
  block("BLOCK"),
  paragraph("PARAGRAPH"),
  line("LINE"),
  token("TOKEN"),
  visualElement("VISUAL_ELEMENT"),
  table("TABLE"),
  formField("FORM_FIELD");

  static GoogleCloudDocumentaiV1DocumentPageAnchorPageRefLayoutType fromValue(
    String value,
  ) => switch (value) {
    "LAYOUT_TYPE_UNSPECIFIED" => .layoutTypeUnspecified,
    "BLOCK" => .block,
    "PARAGRAPH" => .paragraph,
    "LINE" => .line,
    "TOKEN" => .token,
    "VISUAL_ELEMENT" => .visualElement,
    "TABLE" => .table,
    "FORM_FIELD" => .formField,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDocumentaiV1DocumentPageAnchorPageRefLayoutType value: $value',
    ),
  };
}

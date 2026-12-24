import 'package:pulumi/pulumi.dart' as pulumi;

/// Detected break type.
enum GoogleCloudDocumentaiV1DocumentPageTokenDetectedBreakType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  space("SPACE"),
  wideSpace("WIDE_SPACE"),
  hyphen("HYPHEN");

  static GoogleCloudDocumentaiV1DocumentPageTokenDetectedBreakType fromValue(
    String value,
  ) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "SPACE" => .space,
    "WIDE_SPACE" => .wideSpace,
    "HYPHEN" => .hyphen,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDocumentaiV1DocumentPageTokenDetectedBreakType value: $value',
    ),
  };
}

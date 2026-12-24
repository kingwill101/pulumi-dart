import 'package:pulumi/pulumi.dart' as pulumi;

/// Determines how unexpected segments (segments not matched to the schema) are handled.
enum SchemaPackageUnexpectedSegmentHandling(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unexpectedSegmentHandlingModeUnspecified(
    "UNEXPECTED_SEGMENT_HANDLING_MODE_UNSPECIFIED",
  ),
  fail("FAIL"),
  skip("SKIP"),
  parse("PARSE");

  static SchemaPackageUnexpectedSegmentHandling fromValue(String value) =>
      switch (value) {
        "UNEXPECTED_SEGMENT_HANDLING_MODE_UNSPECIFIED" =>
          .unexpectedSegmentHandlingModeUnspecified,
        "FAIL" => .fail,
        "SKIP" => .skip,
        "PARSE" => .parse,
        _ => throw ArgumentError(
          'Unknown SchemaPackageUnexpectedSegmentHandling value: $value',
        ),
      };
}

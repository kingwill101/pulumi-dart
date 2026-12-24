import 'package:pulumi/pulumi.dart' as pulumi;

/// Determines how unexpected segments (segments not matched to the schema) are handled.
enum SchemaPackageUnexpectedSegmentHandlingHealthcareV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  unexpectedSegmentHandlingModeUnspecified(
    "UNEXPECTED_SEGMENT_HANDLING_MODE_UNSPECIFIED",
  ),
  fail("FAIL"),
  skip("SKIP"),
  parse("PARSE");

  static SchemaPackageUnexpectedSegmentHandlingHealthcareV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "UNEXPECTED_SEGMENT_HANDLING_MODE_UNSPECIFIED" =>
      .unexpectedSegmentHandlingModeUnspecified,
    "FAIL" => .fail,
    "SKIP" => .skip,
    "PARSE" => .parse,
    _ => throw ArgumentError(
      'Unknown SchemaPackageUnexpectedSegmentHandlingHealthcareV1beta1 value: $value',
    ),
  };
}

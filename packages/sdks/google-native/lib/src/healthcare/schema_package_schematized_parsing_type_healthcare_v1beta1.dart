import 'package:pulumi/pulumi.dart' as pulumi;

/// Determines how messages that fail to parse are handled.
enum SchemaPackageSchematizedParsingTypeHealthcareV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  schematizedParsingTypeUnspecified("SCHEMATIZED_PARSING_TYPE_UNSPECIFIED"),
  softFail("SOFT_FAIL"),
  hardFail("HARD_FAIL");

  static SchemaPackageSchematizedParsingTypeHealthcareV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "SCHEMATIZED_PARSING_TYPE_UNSPECIFIED" =>
      .schematizedParsingTypeUnspecified,
    "SOFT_FAIL" => .softFail,
    "HARD_FAIL" => .hardFail,
    _ => throw ArgumentError(
      'Unknown SchemaPackageSchematizedParsingTypeHealthcareV1beta1 value: $value',
    ),
  };
}

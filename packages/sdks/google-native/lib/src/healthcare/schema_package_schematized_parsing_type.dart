import 'package:pulumi/pulumi.dart' as pulumi;

/// Determines how messages that fail to parse are handled.
enum SchemaPackageSchematizedParsingType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  schematizedParsingTypeUnspecified("SCHEMATIZED_PARSING_TYPE_UNSPECIFIED"),
  softFail("SOFT_FAIL"),
  hardFail("HARD_FAIL");

  static SchemaPackageSchematizedParsingType fromValue(String value) =>
      switch (value) {
        "SCHEMATIZED_PARSING_TYPE_UNSPECIFIED" =>
          .schematizedParsingTypeUnspecified,
        "SOFT_FAIL" => .softFail,
        "HARD_FAIL" => .hardFail,
        _ => throw ArgumentError(
          'Unknown SchemaPackageSchematizedParsingType value: $value',
        ),
      };
}

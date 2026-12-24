import 'package:pulumi/pulumi.dart' as pulumi;

/// Common characters to not transform when masking. Useful to avoid removing punctuation.
enum GooglePrivacyDlpV2CharsToIgnoreCommonCharactersToIgnore(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  commonCharsToIgnoreUnspecified("COMMON_CHARS_TO_IGNORE_UNSPECIFIED"),
  numeric("NUMERIC"),
  alphaUpperCase("ALPHA_UPPER_CASE"),
  alphaLowerCase("ALPHA_LOWER_CASE"),
  punctuation("PUNCTUATION"),
  whitespace("WHITESPACE");

  static GooglePrivacyDlpV2CharsToIgnoreCommonCharactersToIgnore fromValue(
    String value,
  ) => switch (value) {
    "COMMON_CHARS_TO_IGNORE_UNSPECIFIED" => .commonCharsToIgnoreUnspecified,
    "NUMERIC" => .numeric,
    "ALPHA_UPPER_CASE" => .alphaUpperCase,
    "ALPHA_LOWER_CASE" => .alphaLowerCase,
    "PUNCTUATION" => .punctuation,
    "WHITESPACE" => .whitespace,
    _ => throw ArgumentError(
      'Unknown GooglePrivacyDlpV2CharsToIgnoreCommonCharactersToIgnore value: $value',
    ),
  };
}

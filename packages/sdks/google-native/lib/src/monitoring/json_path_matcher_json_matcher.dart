import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of JSONPath match that will be applied to the JSON output (ContentMatcher.content)
enum JsonPathMatcherJsonMatcher(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  jsonPathMatcherOptionUnspecified("JSON_PATH_MATCHER_OPTION_UNSPECIFIED"),
  exactMatch("EXACT_MATCH"),
  regexMatch("REGEX_MATCH");

  static JsonPathMatcherJsonMatcher fromValue(String value) => switch (value) {
    "JSON_PATH_MATCHER_OPTION_UNSPECIFIED" => .jsonPathMatcherOptionUnspecified,
    "EXACT_MATCH" => .exactMatch,
    "REGEX_MATCH" => .regexMatch,
    _ => throw ArgumentError(
      'Unknown JsonPathMatcherJsonMatcher value: $value',
    ),
  };
}

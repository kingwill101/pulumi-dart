import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of content matcher that will be applied to the server output, compared to the content string when the check is run.
enum ContentMatcherMatcher(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  contentMatcherOptionUnspecified("CONTENT_MATCHER_OPTION_UNSPECIFIED"),
  containsString("CONTAINS_STRING"),
  notContainsString("NOT_CONTAINS_STRING"),
  matchesRegex("MATCHES_REGEX"),
  notMatchesRegex("NOT_MATCHES_REGEX"),
  matchesJsonPath("MATCHES_JSON_PATH"),
  notMatchesJsonPath("NOT_MATCHES_JSON_PATH");

  static ContentMatcherMatcher fromValue(String value) => switch (value) {
    "CONTENT_MATCHER_OPTION_UNSPECIFIED" => .contentMatcherOptionUnspecified,
    "CONTAINS_STRING" => .containsString,
    "NOT_CONTAINS_STRING" => .notContainsString,
    "MATCHES_REGEX" => .matchesRegex,
    "NOT_MATCHES_REGEX" => .notMatchesRegex,
    "MATCHES_JSON_PATH" => .matchesJsonPath,
    "NOT_MATCHES_JSON_PATH" => .notMatchesJsonPath,
    _ => throw ArgumentError('Unknown ContentMatcherMatcher value: $value'),
  };
}

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines how Frontdoor caches requests that include query strings. You can ignore any query strings when caching, ignore specific query strings, cache every request with a unique URL, or cache specific query strings.
enum RuleQueryStringCachingBehavior(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  ignoreQueryString("IgnoreQueryString"),
  useQueryString("UseQueryString"),
  ignoreSpecifiedQueryStrings("IgnoreSpecifiedQueryStrings"),
  includeSpecifiedQueryStrings("IncludeSpecifiedQueryStrings");

  static RuleQueryStringCachingBehavior fromValue(String value) =>
      switch (value) {
        "IgnoreQueryString" => .ignoreQueryString,
        "UseQueryString" => .useQueryString,
        "IgnoreSpecifiedQueryStrings" => .ignoreSpecifiedQueryStrings,
        "IncludeSpecifiedQueryStrings" => .includeSpecifiedQueryStrings,
        _ => throw ArgumentError(
          'Unknown RuleQueryStringCachingBehavior value: $value',
        ),
      };
}

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines how CDN caches requests that include query strings. You can ignore any query strings when caching, bypass caching to prevent requests that contain query strings from being cached, or cache every request with a unique URL.
enum QueryStringCachingBehavior(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIgnoreQueryString("IgnoreQueryString"),
  valueBypassCaching("BypassCaching"),
  valueUseQueryString("UseQueryString"),
  valueNotSet("NotSet");

  static QueryStringCachingBehavior fromValue(String value) => switch (value) {
    "IgnoreQueryString" => .valueIgnoreQueryString,
    "BypassCaching" => .valueBypassCaching,
    "UseQueryString" => .valueUseQueryString,
    "NotSet" => .valueNotSet,
    _ => throw ArgumentError(
      'Unknown QueryStringCachingBehavior value: $value',
    ),
  };
}

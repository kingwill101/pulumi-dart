import 'package:pulumi/pulumi.dart' as pulumi;

/// The variable to be excluded.
enum OwaspCrsExclusionEntryMatchVariable(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueRequestHeaderNames("RequestHeaderNames"),
  valueRequestCookieNames("RequestCookieNames"),
  valueRequestArgNames("RequestArgNames"),
  valueRequestHeaderKeys("RequestHeaderKeys"),
  valueRequestHeaderValues("RequestHeaderValues"),
  valueRequestCookieKeys("RequestCookieKeys"),
  valueRequestCookieValues("RequestCookieValues"),
  valueRequestArgKeys("RequestArgKeys"),
  valueRequestArgValues("RequestArgValues");

  static OwaspCrsExclusionEntryMatchVariable fromValue(String value) =>
      switch (value) {
        "RequestHeaderNames" => .valueRequestHeaderNames,
        "RequestCookieNames" => .valueRequestCookieNames,
        "RequestArgNames" => .valueRequestArgNames,
        "RequestHeaderKeys" => .valueRequestHeaderKeys,
        "RequestHeaderValues" => .valueRequestHeaderValues,
        "RequestCookieKeys" => .valueRequestCookieKeys,
        "RequestCookieValues" => .valueRequestCookieValues,
        "RequestArgKeys" => .valueRequestArgKeys,
        "RequestArgValues" => .valueRequestArgValues,
        _ => throw ArgumentError(
          'Unknown OwaspCrsExclusionEntryMatchVariable value: $value',
        ),
      };
}

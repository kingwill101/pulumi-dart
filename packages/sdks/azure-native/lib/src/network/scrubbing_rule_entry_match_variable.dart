import 'package:pulumi/pulumi.dart' as pulumi;

/// The variable to be scrubbed from the logs.
enum ScrubbingRuleEntryMatchVariable(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueRequestHeaderNames("RequestHeaderNames"),
  valueRequestCookieNames("RequestCookieNames"),
  valueRequestArgNames("RequestArgNames"),
  valueRequestPostArgNames("RequestPostArgNames"),
  valueRequestJSONArgNames("RequestJSONArgNames"),
  valueRequestIPAddress("RequestIPAddress");

  static ScrubbingRuleEntryMatchVariable fromValue(String value) =>
      switch (value) {
        "RequestHeaderNames" => .valueRequestHeaderNames,
        "RequestCookieNames" => .valueRequestCookieNames,
        "RequestArgNames" => .valueRequestArgNames,
        "RequestPostArgNames" => .valueRequestPostArgNames,
        "RequestJSONArgNames" => .valueRequestJSONArgNames,
        "RequestIPAddress" => .valueRequestIPAddress,
        _ => throw ArgumentError(
          'Unknown ScrubbingRuleEntryMatchVariable value: $value',
        ),
      };
}

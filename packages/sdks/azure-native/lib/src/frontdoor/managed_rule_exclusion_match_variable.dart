import 'package:pulumi/pulumi.dart' as pulumi;

/// The variable type to be excluded.
enum ManagedRuleExclusionMatchVariable(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  requestHeaderNames("RequestHeaderNames"),
  requestCookieNames("RequestCookieNames"),
  queryStringArgNames("QueryStringArgNames"),
  requestBodyPostArgNames("RequestBodyPostArgNames"),
  requestBodyJsonArgNames("RequestBodyJsonArgNames");

  static ManagedRuleExclusionMatchVariable fromValue(String value) =>
      switch (value) {
        "RequestHeaderNames" => .requestHeaderNames,
        "RequestCookieNames" => .requestCookieNames,
        "QueryStringArgNames" => .queryStringArgNames,
        "RequestBodyPostArgNames" => .requestBodyPostArgNames,
        "RequestBodyJsonArgNames" => .requestBodyJsonArgNames,
        _ => throw ArgumentError(
          'Unknown ManagedRuleExclusionMatchVariable value: $value',
        ),
      };
}

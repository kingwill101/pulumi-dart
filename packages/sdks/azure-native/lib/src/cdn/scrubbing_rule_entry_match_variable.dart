import 'package:pulumi/pulumi.dart' as pulumi;

/// The variable to be scrubbed from the logs.
enum ScrubbingRuleEntryMatchVariable(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  requestIPAddress("RequestIPAddress"),
  requestUri("RequestUri"),
  queryStringArgNames("QueryStringArgNames");

  static ScrubbingRuleEntryMatchVariable fromValue(String value) =>
      switch (value) {
        "RequestIPAddress" => .requestIPAddress,
        "RequestUri" => .requestUri,
        "QueryStringArgNames" => .queryStringArgNames,
        _ => throw ArgumentError(
          'Unknown ScrubbingRuleEntryMatchVariable value: $value',
        ),
      };
}

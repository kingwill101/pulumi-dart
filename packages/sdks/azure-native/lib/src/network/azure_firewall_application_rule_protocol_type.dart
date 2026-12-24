import 'package:pulumi/pulumi.dart' as pulumi;

/// Protocol type.
enum AzureFirewallApplicationRuleProtocolType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHttp("Http"),
  valueHttps("Https"),
  valueMssql("Mssql");

  static AzureFirewallApplicationRuleProtocolType fromValue(String value) =>
      switch (value) {
        "Http" => .valueHttp,
        "Https" => .valueHttps,
        "Mssql" => .valueMssql,
        _ => throw ArgumentError(
          'Unknown AzureFirewallApplicationRuleProtocolType value: $value',
        ),
      };
}

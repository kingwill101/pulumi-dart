import 'package:pulumi/pulumi.dart' as pulumi;

/// Network protocol this rule applies to.
enum SecurityConfigurationRuleProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTcp("Tcp"),
  valueUdp("Udp"),
  valueIcmp("Icmp"),
  valueEsp("Esp"),
  valueAny("Any"),
  valueAh("Ah");

  static SecurityConfigurationRuleProtocol fromValue(String value) =>
      switch (value) {
        "Tcp" => .valueTcp,
        "Udp" => .valueUdp,
        "Icmp" => .valueIcmp,
        "Esp" => .valueEsp,
        "Any" => .valueAny,
        "Ah" => .valueAh,
        _ => throw ArgumentError(
          'Unknown SecurityConfigurationRuleProtocol value: $value',
        ),
      };
}

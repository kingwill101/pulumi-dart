import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates if the traffic matched against the rule in inbound or outbound.
enum SecurityConfigurationRuleDirection(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInbound("Inbound"),
  valueOutbound("Outbound");

  static SecurityConfigurationRuleDirection fromValue(String value) =>
      switch (value) {
        "Inbound" => .valueInbound,
        "Outbound" => .valueOutbound,
        _ => throw ArgumentError(
          'Unknown SecurityConfigurationRuleDirection value: $value',
        ),
      };
}

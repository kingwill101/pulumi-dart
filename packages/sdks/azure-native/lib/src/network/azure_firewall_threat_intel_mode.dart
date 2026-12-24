import 'package:pulumi/pulumi.dart' as pulumi;

/// The operation mode for Threat Intelligence.
enum AzureFirewallThreatIntelMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAlert("Alert"),
  valueDeny("Deny"),
  valueOff("Off");

  static AzureFirewallThreatIntelMode fromValue(String value) =>
      switch (value) {
        "Alert" => .valueAlert,
        "Deny" => .valueDeny,
        "Off" => .valueOff,
        _ => throw ArgumentError(
          'Unknown AzureFirewallThreatIntelMode value: $value',
        ),
      };
}

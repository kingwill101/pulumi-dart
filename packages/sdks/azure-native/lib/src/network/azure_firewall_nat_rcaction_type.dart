import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of action.
enum AzureFirewallNatRCActionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSnat("Snat"),
  valueDnat("Dnat");

  static AzureFirewallNatRCActionType fromValue(String value) =>
      switch (value) {
        "Snat" => .valueSnat,
        "Dnat" => .valueDnat,
        _ => throw ArgumentError(
          'Unknown AzureFirewallNatRCActionType value: $value',
        ),
      };
}

import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of action.
enum AzureFirewallRCActionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAllow("Allow"),
  valueDeny("Deny");

  static AzureFirewallRCActionType fromValue(String value) => switch (value) {
    "Allow" => .valueAllow,
    "Deny" => .valueDeny,
    _ => throw ArgumentError('Unknown AzureFirewallRCActionType value: $value'),
  };
}

import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the resource.
enum ResourceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  azureFirewalls("azureFirewalls"),
  workspaces("workspaces"),
  automationAccounts("automationAccounts"),
  dashboards("dashboards"),
  userAssignedIdentities("userAssignedIdentities"),
  bastionHosts("bastionHosts"),
  ddosProtectionPlans("ddosProtectionPlans"),
  networkSecurityGroups("networkSecurityGroups"),
  virtualNetworks("virtualNetworks"),
  routeTables("routeTables");

  static ResourceType fromValue(String value) => switch (value) {
    "azureFirewalls" => .azureFirewalls,
    "workspaces" => .workspaces,
    "automationAccounts" => .automationAccounts,
    "dashboards" => .dashboards,
    "userAssignedIdentities" => .userAssignedIdentities,
    "bastionHosts" => .bastionHosts,
    "ddosProtectionPlans" => .ddosProtectionPlans,
    "networkSecurityGroups" => .networkSecurityGroups,
    "virtualNetworks" => .virtualNetworks,
    "routeTables" => .routeTables,
    _ => throw ArgumentError('Unknown ResourceType value: $value'),
  };
}

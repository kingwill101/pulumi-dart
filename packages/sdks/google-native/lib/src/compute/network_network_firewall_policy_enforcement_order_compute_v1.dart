import 'package:pulumi/pulumi.dart' as pulumi;

/// The network firewall policy enforcement order. Can be either AFTER_CLASSIC_FIREWALL or BEFORE_CLASSIC_FIREWALL. Defaults to AFTER_CLASSIC_FIREWALL if the field is not specified.
enum NetworkNetworkFirewallPolicyEnforcementOrderComputeV1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  afterClassicFirewall("AFTER_CLASSIC_FIREWALL"),
  beforeClassicFirewall("BEFORE_CLASSIC_FIREWALL");

  static NetworkNetworkFirewallPolicyEnforcementOrderComputeV1 fromValue(
    String value,
  ) => switch (value) {
    "AFTER_CLASSIC_FIREWALL" => .afterClassicFirewall,
    "BEFORE_CLASSIC_FIREWALL" => .beforeClassicFirewall,
    _ => throw ArgumentError(
      'Unknown NetworkNetworkFirewallPolicyEnforcementOrderComputeV1 value: $value',
    ),
  };
}

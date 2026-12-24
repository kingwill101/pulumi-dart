import 'package:pulumi/pulumi.dart' as pulumi;

/// IDPS profile name. When attached to a parent policy, the firewall's effective profile is the profile name of the parent policy.
enum FirewallPolicyIntrusionDetectionProfileType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  valueBasic("Basic"),
  valueStandard("Standard"),
  valueAdvanced("Advanced"),
  valueExtended("Extended");

  static FirewallPolicyIntrusionDetectionProfileType fromValue(String value) =>
      switch (value) {
        "Basic" => .valueBasic,
        "Standard" => .valueStandard,
        "Advanced" => .valueAdvanced,
        "Extended" => .valueExtended,
        _ => throw ArgumentError(
          'Unknown FirewallPolicyIntrusionDetectionProfileType value: $value',
        ),
      };
}

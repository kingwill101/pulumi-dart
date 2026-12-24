import 'package:pulumi/pulumi.dart' as pulumi;

/// Intrusion detection general state. When attached to a parent policy, the firewall's effective IDPS mode is the stricter mode of the two.
enum FirewallPolicyIntrusionDetectionStateType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueOff("Off"),
  valueAlert("Alert"),
  valueDeny("Deny");

  static FirewallPolicyIntrusionDetectionStateType fromValue(String value) =>
      switch (value) {
        "Off" => .valueOff,
        "Alert" => .valueAlert,
        "Deny" => .valueDeny,
        _ => throw ArgumentError(
          'Unknown FirewallPolicyIntrusionDetectionStateType value: $value',
        ),
      };
}

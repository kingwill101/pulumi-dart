import 'package:pulumi/pulumi.dart' as pulumi;

/// The profile-level monitoring status of the Traffic Manager profile.
enum ProfileMonitorStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  checkingEndpoints("CheckingEndpoints"),
  online("Online"),
  degraded("Degraded"),
  disabled("Disabled"),
  inactive("Inactive");

  static ProfileMonitorStatus fromValue(String value) => switch (value) {
    "CheckingEndpoints" => .checkingEndpoints,
    "Online" => .online,
    "Degraded" => .degraded,
    "Disabled" => .disabled,
    "Inactive" => .inactive,
    _ => throw ArgumentError('Unknown ProfileMonitorStatus value: $value'),
  };
}

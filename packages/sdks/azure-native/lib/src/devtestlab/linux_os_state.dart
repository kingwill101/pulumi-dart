import 'package:pulumi/pulumi.dart' as pulumi;

/// The state of the Linux OS (i.e. NonDeprovisioned, DeprovisionRequested, DeprovisionApplied).
enum LinuxOsState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  nonDeprovisioned("NonDeprovisioned"),
  deprovisionRequested("DeprovisionRequested"),
  deprovisionApplied("DeprovisionApplied");

  static LinuxOsState fromValue(String value) => switch (value) {
    "NonDeprovisioned" => .nonDeprovisioned,
    "DeprovisionRequested" => .deprovisionRequested,
    "DeprovisionApplied" => .deprovisionApplied,
    _ => throw ArgumentError('Unknown LinuxOsState value: $value'),
  };
}

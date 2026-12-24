import 'package:pulumi/pulumi.dart' as pulumi;

/// Justification for entering or exiting Maintenance Mode
enum Justification(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNetworking("Networking"),
  valueGovernance("Governance"),
  valueOff("Off");

  static Justification fromValue(String value) => switch (value) {
    "Networking" => .valueNetworking,
    "Governance" => .valueGovernance,
    "Off" => .valueOff,
    _ => throw ArgumentError('Unknown Justification value: $value'),
  };
}

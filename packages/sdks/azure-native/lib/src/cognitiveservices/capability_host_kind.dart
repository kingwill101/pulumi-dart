import 'package:pulumi/pulumi.dart' as pulumi;

/// Kind of this capability host.
enum CapabilityHostKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAgents("Agents");

  static CapabilityHostKind fromValue(String value) => switch (value) {
    "Agents" => .valueAgents,
    _ => throw ArgumentError('Unknown CapabilityHostKind value: $value'),
  };
}

import 'package:pulumi/pulumi.dart' as pulumi;

/// vm-host placement policy affinity strength (should/must)
enum AffinityStrength(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  should("Should"),
  must("Must");

  static AffinityStrength fromValue(String value) => switch (value) {
    "Should" => .should,
    "Must" => .must,
    _ => throw ArgumentError('Unknown AffinityStrength value: $value'),
  };
}

import 'package:pulumi/pulumi.dart' as pulumi;

/// Strategy for distributing VMs across zones in a region.
enum LocationPolicyTargetShape(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  any("ANY"),
  anySingleZone("ANY_SINGLE_ZONE"),
  balanced("BALANCED");

  static LocationPolicyTargetShape fromValue(String value) => switch (value) {
    "ANY" => .any,
    "ANY_SINGLE_ZONE" => .anySingleZone,
    "BALANCED" => .balanced,
    _ => throw ArgumentError('Unknown LocationPolicyTargetShape value: $value'),
  };
}

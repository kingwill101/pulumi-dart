import 'package:pulumi/pulumi.dart' as pulumi;

/// Edge Machine type.
enum EdgeMachineKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  standard("Standard"),
  dedicated("Dedicated");

  static EdgeMachineKind fromValue(String value) => switch (value) {
    "Standard" => .standard,
    "Dedicated" => .dedicated,
    _ => throw ArgumentError('Unknown EdgeMachineKind value: $value'),
  };
}

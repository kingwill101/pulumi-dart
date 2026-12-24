import 'package:pulumi/pulumi.dart' as pulumi;

/// HyperVGenerations supported by Azure VMs.
enum HyperVGeneration(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  gen1("Gen1"),
  gen2("Gen2");

  static HyperVGeneration fromValue(String value) => switch (value) {
    "Gen1" => .gen1,
    "Gen2" => .gen2,
    _ => throw ArgumentError('Unknown HyperVGeneration value: $value'),
  };
}

import 'package:pulumi/pulumi.dart' as pulumi;

/// The hypervisor generation of the Virtual Machine [V1, V2]
enum HyperVGeneration(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  v1("V1"),
  v2("V2");

  static HyperVGeneration fromValue(String value) => switch (value) {
    "V1" => .v1,
    "V2" => .v2,
    _ => throw ArgumentError('Unknown HyperVGeneration value: $value'),
  };
}

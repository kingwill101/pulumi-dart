import 'package:pulumi/pulumi.dart' as pulumi;

/// Information about the connected appliance.
enum Provider(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  vMWare("VMWare"),
  hCI("HCI"),
  sCVMM("SCVMM");

  static Provider fromValue(String value) => switch (value) {
    "VMWare" => .vMWare,
    "HCI" => .hCI,
    "SCVMM" => .sCVMM,
    _ => throw ArgumentError('Unknown Provider value: $value'),
  };
}

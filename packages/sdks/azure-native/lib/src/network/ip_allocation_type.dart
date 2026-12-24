import 'package:pulumi/pulumi.dart' as pulumi;

/// The type for the IpAllocation.
enum IpAllocationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUndefined("Undefined"),
  valueHypernet("Hypernet");

  static IpAllocationType fromValue(String value) => switch (value) {
    "Undefined" => .valueUndefined,
    "Hypernet" => .valueHypernet,
    _ => throw ArgumentError('Unknown IpAllocationType value: $value'),
  };
}

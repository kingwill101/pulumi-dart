import 'package:pulumi/pulumi.dart' as pulumi;

/// Private IP address allocation method.
enum IpAllocationMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStatic("Static"),
  valueDynamic("Dynamic");

  static IpAllocationMethod fromValue(String value) => switch (value) {
    "Static" => .valueStatic,
    "Dynamic" => .valueDynamic,
    _ => throw ArgumentError('Unknown IpAllocationMethod value: $value'),
  };
}

import 'package:pulumi/pulumi.dart' as pulumi;

/// The private IP address allocation method.
enum IPAllocationMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStatic("Static"),
  valueDynamic("Dynamic");

  static IPAllocationMethod fromValue(String value) => switch (value) {
    "Static" => .valueStatic,
    "Dynamic" => .valueDynamic,
    _ => throw ArgumentError('Unknown IPAllocationMethod value: $value'),
  };
}

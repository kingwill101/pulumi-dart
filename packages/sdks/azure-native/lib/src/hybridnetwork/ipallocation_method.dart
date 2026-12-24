import 'package:pulumi/pulumi.dart' as pulumi;

/// IP address allocation method.
enum IPAllocationMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueStatic("Static"),
  valueDynamic("Dynamic");

  static IPAllocationMethod fromValue(String value) => switch (value) {
    "Unknown" => .valueUnknown,
    "Static" => .valueStatic,
    "Dynamic" => .valueDynamic,
    _ => throw ArgumentError('Unknown IPAllocationMethod value: $value'),
  };
}

import 'package:pulumi/pulumi.dart' as pulumi;

/// The method that private IP address is allocated.
enum PrivateIPAllocationMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDynamic("dynamic"),
  valueStatic("static");

  static PrivateIPAllocationMethod fromValue(String value) => switch (value) {
    "dynamic" => .valueDynamic,
    "static" => .valueStatic,
    _ => throw ArgumentError('Unknown PrivateIPAllocationMethod value: $value'),
  };
}

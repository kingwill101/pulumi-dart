import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the mac address type.
enum AllocationMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDynamic("Dynamic"),
  valueStatic("Static");

  static AllocationMethod fromValue(String value) => switch (value) {
    "Dynamic" => .valueDynamic,
    "Static" => .valueStatic,
    _ => throw ArgumentError('Unknown AllocationMethod value: $value'),
  };
}

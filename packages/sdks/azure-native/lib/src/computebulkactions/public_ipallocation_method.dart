import 'package:pulumi/pulumi.dart' as pulumi;

/// Specify the public IP allocation type
enum PublicIPAllocationMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dynamic_("Dynamic"),
  static("Static");

  static PublicIPAllocationMethod fromValue(String value) => switch (value) {
    "Dynamic" => .dynamic_,
    "Static" => .static,
    _ => throw ArgumentError('Unknown PublicIPAllocationMethod value: $value'),
  };
}

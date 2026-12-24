import 'package:pulumi/pulumi.dart' as pulumi;

/// Edge Solution type to support polymorphic resource.
enum EdgeDeviceKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  hCI("HCI");

  static EdgeDeviceKind fromValue(String value) => switch (value) {
    "HCI" => .hCI,
    _ => throw ArgumentError('Unknown EdgeDeviceKind value: $value'),
  };
}

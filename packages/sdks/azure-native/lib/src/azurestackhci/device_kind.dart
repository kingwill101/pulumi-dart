import 'package:pulumi/pulumi.dart' as pulumi;

/// Device kind to support polymorphic resource.
enum DeviceKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  hCI("HCI");

  static DeviceKind fromValue(String value) => switch (value) {
    "HCI" => .hCI,
    _ => throw ArgumentError('Unknown DeviceKind value: $value'),
  };
}

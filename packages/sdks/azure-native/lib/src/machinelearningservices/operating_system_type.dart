import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of operating system.
enum OperatingSystemType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  linux("Linux"),
  windows("Windows");

  static OperatingSystemType fromValue(String value) => switch (value) {
    "Linux" => .linux,
    "Windows" => .windows,
    _ => throw ArgumentError('Unknown OperatingSystemType value: $value'),
  };
}

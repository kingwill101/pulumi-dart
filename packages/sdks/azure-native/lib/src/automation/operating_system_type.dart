import 'package:pulumi/pulumi.dart' as pulumi;

/// operating system of target machines
enum OperatingSystemType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  windows("Windows"),
  linux("Linux");

  static OperatingSystemType fromValue(String value) => switch (value) {
    "Windows" => .windows,
    "Linux" => .linux,
    _ => throw ArgumentError('Unknown OperatingSystemType value: $value'),
  };
}

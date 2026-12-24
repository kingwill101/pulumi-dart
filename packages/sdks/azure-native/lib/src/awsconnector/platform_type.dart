import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum PlatformType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  linux("Linux"),
  macOS("MacOS"),
  windows("Windows");

  static PlatformType fromValue(String value) => switch (value) {
    "Linux" => .linux,
    "MacOS" => .macOS,
    "Windows" => .windows,
    _ => throw ArgumentError('Unknown PlatformType value: $value'),
  };
}

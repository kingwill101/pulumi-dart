import 'package:pulumi/pulumi.dart' as pulumi;

/// The OS Type
enum OSType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  linux("Linux"),
  windows("Windows");

  static OSType fromValue(String value) => switch (value) {
    "Linux" => .linux,
    "Windows" => .windows,
    _ => throw ArgumentError('Unknown OSType value: $value'),
  };
}

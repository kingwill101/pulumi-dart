import 'package:pulumi/pulumi.dart' as pulumi;

/// Compute OS Type
enum OsType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  linux("Linux"),
  windows("Windows");

  static OsType fromValue(String value) => switch (value) {
    "Linux" => .linux,
    "Windows" => .windows,
    _ => throw ArgumentError('Unknown OsType value: $value'),
  };
}

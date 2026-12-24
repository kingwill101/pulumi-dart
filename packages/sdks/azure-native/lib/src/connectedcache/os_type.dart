import 'package:pulumi/pulumi.dart' as pulumi;

/// Operating system of the cache node
enum OsType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  windows("Windows"),
  linux("Linux"),
  eflow("Eflow");

  static OsType fromValue(String value) => switch (value) {
    "Windows" => .windows,
    "Linux" => .linux,
    "Eflow" => .eflow,
    _ => throw ArgumentError('Unknown OsType value: $value'),
  };
}

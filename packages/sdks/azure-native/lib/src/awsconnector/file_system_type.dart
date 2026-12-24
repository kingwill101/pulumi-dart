import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum FileSystemType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  eFS("EFS");

  static FileSystemType fromValue(String value) => switch (value) {
    "EFS" => .eFS,
    _ => throw ArgumentError('Unknown FileSystemType value: $value'),
  };
}

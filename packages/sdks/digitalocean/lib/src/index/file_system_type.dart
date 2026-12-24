import 'package:pulumi/pulumi.dart' as pulumi;

enum FileSystemType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  eXT4("ext4"),
  xFS("xfs");

  static FileSystemType fromValue(String value) => switch (value) {
    "ext4" => .eXT4,
    "xfs" => .xFS,
    _ => throw ArgumentError('Unknown FileSystemType value: $value'),
  };
}

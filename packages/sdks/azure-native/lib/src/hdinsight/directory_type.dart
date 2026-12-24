import 'package:pulumi/pulumi.dart' as pulumi;

/// The directory type.
enum DirectoryType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueActiveDirectory("ActiveDirectory");

  static DirectoryType fromValue(String value) => switch (value) {
    "ActiveDirectory" => .valueActiveDirectory,
    _ => throw ArgumentError('Unknown DirectoryType value: $value'),
  };
}

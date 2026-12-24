import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the ephemeral disk settings for operating system disk.
enum DiffDiskOptions(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  local("Local");

  static DiffDiskOptions fromValue(String value) => switch (value) {
    "Local" => .local,
    _ => throw ArgumentError('Unknown DiffDiskOptions value: $value'),
  };
}

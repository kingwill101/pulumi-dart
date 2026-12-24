import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum StorageTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  archive("archive"),
  standard("standard");

  static StorageTier fromValue(String value) => switch (value) {
    "archive" => .archive,
    "standard" => .standard,
    _ => throw ArgumentError('Unknown StorageTier value: $value'),
  };
}

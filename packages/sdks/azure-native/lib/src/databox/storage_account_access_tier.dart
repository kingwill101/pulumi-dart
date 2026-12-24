import 'package:pulumi/pulumi.dart' as pulumi;

enum StorageAccountAccessTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueArchive("Archive");

  static StorageAccountAccessTier fromValue(String value) => switch (value) {
    "Archive" => .valueArchive,
    _ => throw ArgumentError('Unknown StorageAccountAccessTier value: $value'),
  };
}

import 'package:pulumi/pulumi.dart' as pulumi;

/// The overwrite option for the SSIS project migration
enum SsisMigrationOverwriteOption(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIgnore("Ignore"),
  valueOverwrite("Overwrite");

  static SsisMigrationOverwriteOption fromValue(String value) =>
      switch (value) {
        "Ignore" => .valueIgnore,
        "Overwrite" => .valueOverwrite,
        _ => throw ArgumentError(
          'Unknown SsisMigrationOverwriteOption value: $value',
        ),
      };
}

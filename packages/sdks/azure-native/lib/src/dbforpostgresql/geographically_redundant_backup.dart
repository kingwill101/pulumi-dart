import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates if the server is configured to create geographically redundant backups.
enum GeographicallyRedundantBackup(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static GeographicallyRedundantBackup fromValue(String value) =>
      switch (value) {
        "Enabled" => .enabled,
        "Disabled" => .disabled,
        _ => throw ArgumentError(
          'Unknown GeographicallyRedundantBackup value: $value',
        ),
      };
}

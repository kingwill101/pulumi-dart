import 'package:pulumi/pulumi.dart' as pulumi;

/// The versioning state of the bucket.
enum VersioningConfigurationStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  suspended("Suspended");

  static VersioningConfigurationStatus fromValue(String value) =>
      switch (value) {
        "Enabled" => .enabled,
        "Suspended" => .suspended,
        _ => throw ArgumentError(
          'Unknown VersioningConfigurationStatus value: $value',
        ),
      };
}

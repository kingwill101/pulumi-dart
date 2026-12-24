import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the transfer acceleration status of the bucket.
enum AccelerateConfigurationAccelerationStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  suspended("Suspended");

  static AccelerateConfigurationAccelerationStatus fromValue(String value) =>
      switch (value) {
        "Enabled" => .enabled,
        "Suspended" => .suspended,
        _ => throw ArgumentError(
          'Unknown AccelerateConfigurationAccelerationStatus value: $value',
        ),
      };
}

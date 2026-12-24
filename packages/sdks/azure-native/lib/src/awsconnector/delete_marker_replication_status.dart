import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether to replicate delete markers. Disabled by default.
enum DeleteMarkerReplicationStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  enabled("Enabled");

  static DeleteMarkerReplicationStatus fromValue(String value) =>
      switch (value) {
        "Disabled" => .disabled,
        "Enabled" => .enabled,
        _ => throw ArgumentError(
          'Unknown DeleteMarkerReplicationStatus value: $value',
        ),
      };
}

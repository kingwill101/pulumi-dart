import 'package:pulumi/pulumi.dart' as pulumi;

/// Failover policy of the read-only endpoint for the failover group.
enum ReadOnlyEndpointFailoverPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueEnabled("Enabled");

  static ReadOnlyEndpointFailoverPolicy fromValue(String value) =>
      switch (value) {
        "Disabled" => .valueDisabled,
        "Enabled" => .valueEnabled,
        _ => throw ArgumentError(
          'Unknown ReadOnlyEndpointFailoverPolicy value: $value',
        ),
      };
}

import 'package:pulumi/pulumi.dart' as pulumi;

/// Failover policy of the read-write endpoint for the failover group. If failoverPolicy is Automatic then failoverWithDataLossGracePeriodMinutes is required.
enum ReadWriteEndpointFailoverPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueManual("Manual"),
  valueAutomatic("Automatic");

  static ReadWriteEndpointFailoverPolicy fromValue(String value) =>
      switch (value) {
        "Manual" => .valueManual,
        "Automatic" => .valueAutomatic,
        _ => throw ArgumentError(
          'Unknown ReadWriteEndpointFailoverPolicy value: $value',
        ),
      };
}

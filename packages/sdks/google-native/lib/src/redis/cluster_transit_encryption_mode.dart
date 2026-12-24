import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The in-transit encryption for the Redis cluster. If not provided, encryption is disabled for the cluster.
enum ClusterTransitEncryptionMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  transitEncryptionModeUnspecified("TRANSIT_ENCRYPTION_MODE_UNSPECIFIED"),
  transitEncryptionModeDisabled("TRANSIT_ENCRYPTION_MODE_DISABLED"),
  transitEncryptionModeServerAuthentication(
    "TRANSIT_ENCRYPTION_MODE_SERVER_AUTHENTICATION",
  );

  static ClusterTransitEncryptionMode fromValue(String value) =>
      switch (value) {
        "TRANSIT_ENCRYPTION_MODE_UNSPECIFIED" =>
          .transitEncryptionModeUnspecified,
        "TRANSIT_ENCRYPTION_MODE_DISABLED" => .transitEncryptionModeDisabled,
        "TRANSIT_ENCRYPTION_MODE_SERVER_AUTHENTICATION" =>
          .transitEncryptionModeServerAuthentication,
        _ => throw ArgumentError(
          'Unknown ClusterTransitEncryptionMode value: $value',
        ),
      };
}

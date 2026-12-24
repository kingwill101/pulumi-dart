import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The in-transit encryption for the Redis cluster. If not provided, encryption is disabled for the cluster.
enum ClusterTransitEncryptionModeRedisV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  transitEncryptionModeUnspecified("TRANSIT_ENCRYPTION_MODE_UNSPECIFIED"),
  transitEncryptionModeDisabled("TRANSIT_ENCRYPTION_MODE_DISABLED"),
  transitEncryptionModeServerAuthentication(
    "TRANSIT_ENCRYPTION_MODE_SERVER_AUTHENTICATION",
  );

  static ClusterTransitEncryptionModeRedisV1beta1 fromValue(String value) =>
      switch (value) {
        "TRANSIT_ENCRYPTION_MODE_UNSPECIFIED" =>
          .transitEncryptionModeUnspecified,
        "TRANSIT_ENCRYPTION_MODE_DISABLED" => .transitEncryptionModeDisabled,
        "TRANSIT_ENCRYPTION_MODE_SERVER_AUTHENTICATION" =>
          .transitEncryptionModeServerAuthentication,
        _ => throw ArgumentError(
          'Unknown ClusterTransitEncryptionModeRedisV1beta1 value: $value',
        ),
      };
}

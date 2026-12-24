import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The TLS mode of the Redis instance. If not provided, TLS is disabled for the instance.
enum InstanceTransitEncryptionModeRedisV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  transitEncryptionModeUnspecified("TRANSIT_ENCRYPTION_MODE_UNSPECIFIED"),
  serverAuthentication("SERVER_AUTHENTICATION"),
  disabled("DISABLED");

  static InstanceTransitEncryptionModeRedisV1beta1 fromValue(String value) =>
      switch (value) {
        "TRANSIT_ENCRYPTION_MODE_UNSPECIFIED" =>
          .transitEncryptionModeUnspecified,
        "SERVER_AUTHENTICATION" => .serverAuthentication,
        "DISABLED" => .disabled,
        _ => throw ArgumentError(
          'Unknown InstanceTransitEncryptionModeRedisV1beta1 value: $value',
        ),
      };
}

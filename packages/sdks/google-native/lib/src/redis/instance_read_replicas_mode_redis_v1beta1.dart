import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Read replicas mode for the instance. Defaults to READ_REPLICAS_DISABLED.
enum InstanceReadReplicasModeRedisV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  readReplicasModeUnspecified("READ_REPLICAS_MODE_UNSPECIFIED"),
  readReplicasDisabled("READ_REPLICAS_DISABLED"),
  readReplicasEnabled("READ_REPLICAS_ENABLED");

  static InstanceReadReplicasModeRedisV1beta1 fromValue(String value) =>
      switch (value) {
        "READ_REPLICAS_MODE_UNSPECIFIED" => .readReplicasModeUnspecified,
        "READ_REPLICAS_DISABLED" => .readReplicasDisabled,
        "READ_REPLICAS_ENABLED" => .readReplicasEnabled,
        _ => throw ArgumentError(
          'Unknown InstanceReadReplicasModeRedisV1beta1 value: $value',
        ),
      };
}

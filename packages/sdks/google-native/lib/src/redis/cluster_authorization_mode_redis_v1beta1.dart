import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The authorization mode of the Redis cluster. If not provided, auth feature is disabled for the cluster.
enum ClusterAuthorizationModeRedisV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  authModeUnspecified("AUTH_MODE_UNSPECIFIED"),
  authModeIamAuth("AUTH_MODE_IAM_AUTH"),
  authModeDisabled("AUTH_MODE_DISABLED");

  static ClusterAuthorizationModeRedisV1beta1 fromValue(String value) =>
      switch (value) {
        "AUTH_MODE_UNSPECIFIED" => .authModeUnspecified,
        "AUTH_MODE_IAM_AUTH" => .authModeIamAuth,
        "AUTH_MODE_DISABLED" => .authModeDisabled,
        _ => throw ArgumentError(
          'Unknown ClusterAuthorizationModeRedisV1beta1 value: $value',
        ),
      };
}

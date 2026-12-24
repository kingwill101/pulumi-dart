import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The service tier of the instance.
enum InstanceTierRedisV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  tierUnspecified("TIER_UNSPECIFIED"),
  basic("BASIC"),
  standardHa("STANDARD_HA");

  static InstanceTierRedisV1beta1 fromValue(String value) => switch (value) {
    "TIER_UNSPECIFIED" => .tierUnspecified,
    "BASIC" => .basic,
    "STANDARD_HA" => .standardHa,
    _ => throw ArgumentError('Unknown InstanceTierRedisV1beta1 value: $value'),
  };
}

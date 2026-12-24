import 'package:pulumi/pulumi.dart' as pulumi;

/// Location policy used when scaling up a nodepool.
enum NodePoolAutoscalingLocationPolicyContainerV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  locationPolicyUnspecified("LOCATION_POLICY_UNSPECIFIED"),
  balanced("BALANCED"),
  any("ANY");

  static NodePoolAutoscalingLocationPolicyContainerV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "LOCATION_POLICY_UNSPECIFIED" => .locationPolicyUnspecified,
    "BALANCED" => .balanced,
    "ANY" => .any,
    _ => throw ArgumentError(
      'Unknown NodePoolAutoscalingLocationPolicyContainerV1beta1 value: $value',
    ),
  };
}

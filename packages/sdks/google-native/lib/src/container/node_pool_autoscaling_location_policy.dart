import 'package:pulumi/pulumi.dart' as pulumi;

/// Location policy used when scaling up a nodepool.
enum NodePoolAutoscalingLocationPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  locationPolicyUnspecified("LOCATION_POLICY_UNSPECIFIED"),
  balanced("BALANCED"),
  any("ANY");

  static NodePoolAutoscalingLocationPolicy fromValue(String value) =>
      switch (value) {
        "LOCATION_POLICY_UNSPECIFIED" => .locationPolicyUnspecified,
        "BALANCED" => .balanced,
        "ANY" => .any,
        _ => throw ArgumentError(
          'Unknown NodePoolAutoscalingLocationPolicy value: $value',
        ),
      };
}

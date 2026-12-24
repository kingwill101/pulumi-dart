import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the operating mode for this policy. The following modes are available: - OFF: Disables the autoscaler but maintains its configuration. - ONLY_SCALE_OUT: Restricts the autoscaler to add VM instances only. - ON: Enables all autoscaler activities according to its policy. For more information, see "Turning off or restricting an autoscaler"
enum AutoscalingPolicyModeComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  off("OFF"),
  on("ON"),
  onlyScaleOut("ONLY_SCALE_OUT"),
  onlyUp("ONLY_UP");

  static AutoscalingPolicyModeComputeBeta fromValue(String value) =>
      switch (value) {
        "OFF" => .off,
        "ON" => .on,
        "ONLY_SCALE_OUT" => .onlyScaleOut,
        "ONLY_UP" => .onlyUp,
        _ => throw ArgumentError(
          'Unknown AutoscalingPolicyModeComputeBeta value: $value',
        ),
      };
}

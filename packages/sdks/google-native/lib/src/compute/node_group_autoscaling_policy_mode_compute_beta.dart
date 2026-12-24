import 'package:pulumi/pulumi.dart' as pulumi;

/// The autoscaling mode. Set to one of: ON, OFF, or ONLY_SCALE_OUT. For more information, see Autoscaler modes.
enum NodeGroupAutoscalingPolicyModeComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  modeUnspecified("MODE_UNSPECIFIED"),
  off("OFF"),
  on("ON"),
  onlyScaleOut("ONLY_SCALE_OUT");

  static NodeGroupAutoscalingPolicyModeComputeBeta fromValue(String value) =>
      switch (value) {
        "MODE_UNSPECIFIED" => .modeUnspecified,
        "OFF" => .off,
        "ON" => .on,
        "ONLY_SCALE_OUT" => .onlyScaleOut,
        _ => throw ArgumentError(
          'Unknown NodeGroupAutoscalingPolicyModeComputeBeta value: $value',
        ),
      };
}

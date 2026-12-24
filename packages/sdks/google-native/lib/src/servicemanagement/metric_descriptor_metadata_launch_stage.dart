import 'package:pulumi/pulumi.dart' as pulumi;

/// Deprecated. Must use the MetricDescriptor.launch_stage instead.
enum MetricDescriptorMetadataLaunchStage(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  launchStageUnspecified("LAUNCH_STAGE_UNSPECIFIED"),
  unimplemented("UNIMPLEMENTED"),
  prelaunch("PRELAUNCH"),
  earlyAccess("EARLY_ACCESS"),
  alpha("ALPHA"),
  beta("BETA"),
  ga("GA"),
  deprecated("DEPRECATED");

  static MetricDescriptorMetadataLaunchStage fromValue(String value) =>
      switch (value) {
        "LAUNCH_STAGE_UNSPECIFIED" => .launchStageUnspecified,
        "UNIMPLEMENTED" => .unimplemented,
        "PRELAUNCH" => .prelaunch,
        "EARLY_ACCESS" => .earlyAccess,
        "ALPHA" => .alpha,
        "BETA" => .beta,
        "GA" => .ga,
        "DEPRECATED" => .deprecated,
        _ => throw ArgumentError(
          'Unknown MetricDescriptorMetadataLaunchStage value: $value',
        ),
      };
}

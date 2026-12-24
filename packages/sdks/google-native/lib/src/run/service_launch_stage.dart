import 'package:pulumi/pulumi.dart' as pulumi;

/// The launch stage as defined by [Google Cloud Platform Launch Stages](https://cloud.google.com/terms/launch-stages). Cloud Run supports `ALPHA`, `BETA`, and `GA`. If no value is specified, GA is assumed. Set the launch stage to a preview stage on input to allow use of preview features in that stage. On read (or output), describes whether the resource uses preview features. For example, if ALPHA is provided as input, but only BETA and GA-level features are used, this field will be BETA on output.
enum ServiceLaunchStage(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  launchStageUnspecified("LAUNCH_STAGE_UNSPECIFIED"),
  unimplemented("UNIMPLEMENTED"),
  prelaunch("PRELAUNCH"),
  earlyAccess("EARLY_ACCESS"),
  alpha("ALPHA"),
  beta("BETA"),
  ga("GA"),
  deprecated("DEPRECATED");

  static ServiceLaunchStage fromValue(String value) => switch (value) {
    "LAUNCH_STAGE_UNSPECIFIED" => .launchStageUnspecified,
    "UNIMPLEMENTED" => .unimplemented,
    "PRELAUNCH" => .prelaunch,
    "EARLY_ACCESS" => .earlyAccess,
    "ALPHA" => .alpha,
    "BETA" => .beta,
    "GA" => .ga,
    "DEPRECATED" => .deprecated,
    _ => throw ArgumentError('Unknown ServiceLaunchStage value: $value'),
  };
}

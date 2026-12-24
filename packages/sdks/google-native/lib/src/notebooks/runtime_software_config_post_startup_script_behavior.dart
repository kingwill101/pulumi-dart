import 'package:pulumi/pulumi.dart' as pulumi;

/// Behavior for the post startup script.
enum RuntimeSoftwareConfigPostStartupScriptBehavior(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  postStartupScriptBehaviorUnspecified(
    "POST_STARTUP_SCRIPT_BEHAVIOR_UNSPECIFIED",
  ),
  runEveryStart("RUN_EVERY_START"),
  downloadAndRunEveryStart("DOWNLOAD_AND_RUN_EVERY_START");

  static RuntimeSoftwareConfigPostStartupScriptBehavior fromValue(
    String value,
  ) => switch (value) {
    "POST_STARTUP_SCRIPT_BEHAVIOR_UNSPECIFIED" =>
      .postStartupScriptBehaviorUnspecified,
    "RUN_EVERY_START" => .runEveryStart,
    "DOWNLOAD_AND_RUN_EVERY_START" => .downloadAndRunEveryStart,
    _ => throw ArgumentError(
      'Unknown RuntimeSoftwareConfigPostStartupScriptBehavior value: $value',
    ),
  };
}

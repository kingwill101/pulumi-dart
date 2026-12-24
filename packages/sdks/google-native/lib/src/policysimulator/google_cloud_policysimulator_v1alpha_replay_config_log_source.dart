import 'package:pulumi/pulumi.dart' as pulumi;

/// The logs to use as input for the Replay.
enum GoogleCloudPolicysimulatorV1alphaReplayConfigLogSource(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  logSourceUnspecified("LOG_SOURCE_UNSPECIFIED"),
  recentAccesses("RECENT_ACCESSES");

  static GoogleCloudPolicysimulatorV1alphaReplayConfigLogSource fromValue(
    String value,
  ) => switch (value) {
    "LOG_SOURCE_UNSPECIFIED" => .logSourceUnspecified,
    "RECENT_ACCESSES" => .recentAccesses,
    _ => throw ArgumentError(
      'Unknown GoogleCloudPolicysimulatorV1alphaReplayConfigLogSource value: $value',
    ),
  };
}

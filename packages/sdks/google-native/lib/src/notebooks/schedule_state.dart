import 'package:pulumi/pulumi.dart' as pulumi;

enum ScheduleState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stateUnspecified("STATE_UNSPECIFIED"),
  enabled("ENABLED"),
  paused("PAUSED"),
  disabled("DISABLED"),
  updateFailed("UPDATE_FAILED"),
  initializing("INITIALIZING"),
  deleting("DELETING");

  static ScheduleState fromValue(String value) => switch (value) {
    "STATE_UNSPECIFIED" => .stateUnspecified,
    "ENABLED" => .enabled,
    "PAUSED" => .paused,
    "DISABLED" => .disabled,
    "UPDATE_FAILED" => .updateFailed,
    "INITIALIZING" => .initializing,
    "DELETING" => .deleting,
    _ => throw ArgumentError('Unknown ScheduleState value: $value'),
  };
}

import 'package:pulumi/pulumi.dart' as pulumi;

/// The state of this instance upgrade history entry.
enum UpgradeHistoryEntryState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stateUnspecified("STATE_UNSPECIFIED"),
  started("STARTED"),
  succeeded("SUCCEEDED"),
  failed("FAILED");

  static UpgradeHistoryEntryState fromValue(String value) => switch (value) {
    "STATE_UNSPECIFIED" => .stateUnspecified,
    "STARTED" => .started,
    "SUCCEEDED" => .succeeded,
    "FAILED" => .failed,
    _ => throw ArgumentError('Unknown UpgradeHistoryEntryState value: $value'),
  };
}

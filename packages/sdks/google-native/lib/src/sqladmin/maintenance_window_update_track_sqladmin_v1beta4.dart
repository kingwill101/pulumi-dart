import 'package:pulumi/pulumi.dart' as pulumi;

/// Maintenance timing setting: `canary` (Earlier) or `stable` (Later). [Learn more](https://cloud.google.com/sql/docs/mysql/instance-settings#maintenance-timing-2ndgen).
enum MaintenanceWindowUpdateTrackSqladminV1beta4(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  sqlUpdateTrackUnspecified("SQL_UPDATE_TRACK_UNSPECIFIED"),
  canary("canary"),
  stable("stable"),
  week5("week5");

  static MaintenanceWindowUpdateTrackSqladminV1beta4 fromValue(String value) =>
      switch (value) {
        "SQL_UPDATE_TRACK_UNSPECIFIED" => .sqlUpdateTrackUnspecified,
        "canary" => .canary,
        "stable" => .stable,
        "week5" => .week5,
        _ => throw ArgumentError(
          'Unknown MaintenanceWindowUpdateTrackSqladminV1beta4 value: $value',
        ),
      };
}

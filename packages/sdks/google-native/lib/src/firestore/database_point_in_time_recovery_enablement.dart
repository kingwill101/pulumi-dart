import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether to enable the PITR feature on this database.
enum DatabasePointInTimeRecoveryEnablement(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  pointInTimeRecoveryEnablementUnspecified(
    "POINT_IN_TIME_RECOVERY_ENABLEMENT_UNSPECIFIED",
  ),
  pointInTimeRecoveryEnabled("POINT_IN_TIME_RECOVERY_ENABLED"),
  pointInTimeRecoveryDisabled("POINT_IN_TIME_RECOVERY_DISABLED");

  static DatabasePointInTimeRecoveryEnablement fromValue(String value) =>
      switch (value) {
        "POINT_IN_TIME_RECOVERY_ENABLEMENT_UNSPECIFIED" =>
          .pointInTimeRecoveryEnablementUnspecified,
        "POINT_IN_TIME_RECOVERY_ENABLED" => .pointInTimeRecoveryEnabled,
        "POINT_IN_TIME_RECOVERY_DISABLED" => .pointInTimeRecoveryDisabled,
        _ => throw ArgumentError(
          'Unknown DatabasePointInTimeRecoveryEnablement value: $value',
        ),
      };
}

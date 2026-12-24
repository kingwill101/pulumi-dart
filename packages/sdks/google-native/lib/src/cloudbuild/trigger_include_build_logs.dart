import 'package:pulumi/pulumi.dart' as pulumi;

/// If set to INCLUDE_BUILD_LOGS_WITH_STATUS, log url will be shown on GitHub page when build status is final. Setting this field to INCLUDE_BUILD_LOGS_WITH_STATUS for non GitHub triggers results in INVALID_ARGUMENT error.
enum TriggerIncludeBuildLogs(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  includeBuildLogsUnspecified("INCLUDE_BUILD_LOGS_UNSPECIFIED"),
  includeBuildLogsWithStatus("INCLUDE_BUILD_LOGS_WITH_STATUS");

  static TriggerIncludeBuildLogs fromValue(String value) => switch (value) {
    "INCLUDE_BUILD_LOGS_UNSPECIFIED" => .includeBuildLogsUnspecified,
    "INCLUDE_BUILD_LOGS_WITH_STATUS" => .includeBuildLogsWithStatus,
    _ => throw ArgumentError('Unknown TriggerIncludeBuildLogs value: $value'),
  };
}

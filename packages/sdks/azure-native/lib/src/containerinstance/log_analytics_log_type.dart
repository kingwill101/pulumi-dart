import 'package:pulumi/pulumi.dart' as pulumi;

/// The log type to be used.
enum LogAnalyticsLogType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueContainerInsights("ContainerInsights"),
  valueContainerInstanceLogs("ContainerInstanceLogs");

  static LogAnalyticsLogType fromValue(String value) => switch (value) {
    "ContainerInsights" => .valueContainerInsights,
    "ContainerInstanceLogs" => .valueContainerInstanceLogs,
    _ => throw ArgumentError('Unknown LogAnalyticsLogType value: $value'),
  };
}

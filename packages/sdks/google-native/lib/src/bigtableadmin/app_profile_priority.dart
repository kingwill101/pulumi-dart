import 'package:pulumi/pulumi.dart' as pulumi;

/// This field has been deprecated in favor of `standard_isolation.priority`. If you set this field, `standard_isolation.priority` will be set instead. The priority of requests sent using this app profile.
enum AppProfilePriority(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  priorityUnspecified("PRIORITY_UNSPECIFIED"),
  priorityLow("PRIORITY_LOW"),
  priorityMedium("PRIORITY_MEDIUM"),
  priorityHigh("PRIORITY_HIGH");

  static AppProfilePriority fromValue(String value) => switch (value) {
    "PRIORITY_UNSPECIFIED" => .priorityUnspecified,
    "PRIORITY_LOW" => .priorityLow,
    "PRIORITY_MEDIUM" => .priorityMedium,
    "PRIORITY_HIGH" => .priorityHigh,
    _ => throw ArgumentError('Unknown AppProfilePriority value: $value'),
  };
}

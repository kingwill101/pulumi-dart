import 'package:pulumi/pulumi.dart' as pulumi;

/// The priority of requests sent using this app profile.
enum StandardIsolationPriority(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  priorityUnspecified("PRIORITY_UNSPECIFIED"),
  priorityLow("PRIORITY_LOW"),
  priorityMedium("PRIORITY_MEDIUM"),
  priorityHigh("PRIORITY_HIGH");

  static StandardIsolationPriority fromValue(String value) => switch (value) {
    "PRIORITY_UNSPECIFIED" => .priorityUnspecified,
    "PRIORITY_LOW" => .priorityLow,
    "PRIORITY_MEDIUM" => .priorityMedium,
    "PRIORITY_HIGH" => .priorityHigh,
    _ => throw ArgumentError('Unknown StandardIsolationPriority value: $value'),
  };
}

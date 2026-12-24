import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes whether user engagement tracking is enabled or disabled.
enum UserEngagementTracking(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  enabled("Enabled");

  static UserEngagementTracking fromValue(String value) => switch (value) {
    "Disabled" => .disabled,
    "Enabled" => .enabled,
    _ => throw ArgumentError('Unknown UserEngagementTracking value: $value'),
  };
}

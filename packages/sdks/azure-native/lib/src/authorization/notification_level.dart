import 'package:pulumi/pulumi.dart' as pulumi;

/// The notification level.
enum NotificationLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  critical("Critical"),
  all("All");

  static NotificationLevel fromValue(String value) => switch (value) {
    "None" => .none,
    "Critical" => .critical,
    "All" => .all,
    _ => throw ArgumentError('Unknown NotificationLevel value: $value'),
  };
}

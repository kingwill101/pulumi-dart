import 'package:pulumi/pulumi.dart' as pulumi;

/// Name of the stage.
enum NotificationStageName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  shipped("Shipped"),
  delivered("Delivered");

  static NotificationStageName fromValue(String value) => switch (value) {
    "Shipped" => .shipped,
    "Delivered" => .delivered,
    _ => throw ArgumentError('Unknown NotificationStageName value: $value'),
  };
}

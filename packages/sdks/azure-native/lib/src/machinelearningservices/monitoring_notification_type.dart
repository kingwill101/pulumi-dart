import 'package:pulumi/pulumi.dart' as pulumi;

enum MonitoringNotificationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  amlNotification("AmlNotification");

  static MonitoringNotificationType fromValue(String value) => switch (value) {
    "AmlNotification" => .amlNotification,
    _ => throw ArgumentError(
      'Unknown MonitoringNotificationType value: $value',
    ),
  };
}

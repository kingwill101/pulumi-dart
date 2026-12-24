import 'package:pulumi/pulumi.dart' as pulumi;

enum TriggersOn(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIncidents("Incidents"),
  valueAlerts("Alerts");

  static TriggersOn fromValue(String value) => switch (value) {
    "Incidents" => .valueIncidents,
    "Alerts" => .valueAlerts,
    _ => throw ArgumentError('Unknown TriggersOn value: $value'),
  };
}

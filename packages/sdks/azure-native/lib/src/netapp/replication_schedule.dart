import 'package:pulumi/pulumi.dart' as pulumi;

/// Schedule
enum ReplicationSchedule(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  value10minutely("_10minutely"),
  valueHourly("hourly"),
  valueDaily("daily");

  static ReplicationSchedule fromValue(String value) => switch (value) {
    "_10minutely" => .value10minutely,
    "hourly" => .valueHourly,
    "daily" => .valueDaily,
    _ => throw ArgumentError('Unknown ReplicationSchedule value: $value'),
  };
}

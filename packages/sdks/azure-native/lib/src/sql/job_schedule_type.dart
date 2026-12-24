import 'package:pulumi/pulumi.dart' as pulumi;

/// Schedule interval type
enum JobScheduleType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueOnce("Once"),
  valueRecurring("Recurring");

  static JobScheduleType fromValue(String value) => switch (value) {
    "Once" => .valueOnce,
    "Recurring" => .valueRecurring,
    _ => throw ArgumentError('Unknown JobScheduleType value: $value'),
  };
}

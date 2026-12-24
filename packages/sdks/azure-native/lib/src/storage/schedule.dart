import 'package:pulumi/pulumi.dart' as pulumi;

/// This is a required field. This field is used to schedule an inventory formation.
enum Schedule(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDaily("Daily"),
  valueWeekly("Weekly");

  static Schedule fromValue(String value) => switch (value) {
    "Daily" => .valueDaily,
    "Weekly" => .valueWeekly,
    _ => throw ArgumentError('Unknown Schedule value: $value'),
  };
}

import 'package:pulumi/pulumi.dart' as pulumi;

/// The frequency to run the maintenance job
enum Frequency(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueWeekly("Weekly");

  static Frequency fromValue(String value) => switch (value) {
    "Weekly" => .valueWeekly,
    _ => throw ArgumentError('Unknown Frequency value: $value'),
  };
}

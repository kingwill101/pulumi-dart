import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of Goal Template created by customer
enum GoalType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  resiliency("Resiliency");

  static GoalType fromValue(String value) => switch (value) {
    "Resiliency" => .resiliency,
    _ => throw ArgumentError('Unknown GoalType value: $value'),
  };
}

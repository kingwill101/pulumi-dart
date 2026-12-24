import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of goal assignment.
enum GoalAssignmentType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  resiliency("Resiliency");

  static GoalAssignmentType fromValue(String value) => switch (value) {
    "Resiliency" => .resiliency,
    _ => throw ArgumentError('Unknown GoalAssignmentType value: $value'),
  };
}

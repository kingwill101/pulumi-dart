import 'package:pulumi/pulumi.dart' as pulumi;

/// The action the scheduled action should perform in the resources
enum ActionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  start("Start"),
  deallocate("Deallocate"),
  hibernate("Hibernate");

  static ActionType fromValue(String value) => switch (value) {
    "Start" => .start,
    "Deallocate" => .deallocate,
    "Hibernate" => .hibernate,
    _ => throw ArgumentError('Unknown ActionType value: $value'),
  };
}

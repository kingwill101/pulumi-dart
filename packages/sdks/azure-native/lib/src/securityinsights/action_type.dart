import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the automation rule action.
enum ActionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueModifyProperties("ModifyProperties"),
  valueRunPlaybook("RunPlaybook"),
  valueAddIncidentTask("AddIncidentTask");

  static ActionType fromValue(String value) => switch (value) {
    "ModifyProperties" => .valueModifyProperties,
    "RunPlaybook" => .valueRunPlaybook,
    "AddIncidentTask" => .valueAddIncidentTask,
    _ => throw ArgumentError('Unknown ActionType value: $value'),
  };
}

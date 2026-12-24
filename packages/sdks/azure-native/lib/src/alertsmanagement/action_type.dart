import 'package:pulumi/pulumi.dart' as pulumi;

/// Action that should be applied.
enum ActionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  addActionGroups("AddActionGroups"),
  removeAllActionGroups("RemoveAllActionGroups");

  static ActionType fromValue(String value) => switch (value) {
    "AddActionGroups" => .addActionGroups,
    "RemoveAllActionGroups" => .removeAllActionGroups,
    _ => throw ArgumentError('Unknown ActionType value: $value'),
  };
}

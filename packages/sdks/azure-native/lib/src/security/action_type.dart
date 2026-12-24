import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the action that will be triggered by the Automation
enum ActionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  logicApp("LogicApp"),
  eventHub("EventHub"),
  workspace("Workspace"),
  internal("Internal");

  static ActionType fromValue(String value) => switch (value) {
    "LogicApp" => .logicApp,
    "EventHub" => .eventHub,
    "Workspace" => .workspace,
    "Internal" => .internal,
    _ => throw ArgumentError('Unknown ActionType value: $value'),
  };
}

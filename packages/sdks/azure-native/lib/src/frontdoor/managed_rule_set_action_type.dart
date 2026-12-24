import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the rule set action.
enum ManagedRuleSetActionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  block("Block"),
  log("Log"),
  redirect("Redirect");

  static ManagedRuleSetActionType fromValue(String value) => switch (value) {
    "Block" => .block,
    "Log" => .log,
    "Redirect" => .redirect,
    _ => throw ArgumentError('Unknown ManagedRuleSetActionType value: $value'),
  };
}

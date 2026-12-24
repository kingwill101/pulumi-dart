import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes what action to be applied when rule matches
enum ActionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  allow("Allow"),
  block("Block"),
  log("Log"),
  redirect("Redirect");

  static ActionType fromValue(String value) => switch (value) {
    "Allow" => .allow,
    "Block" => .block,
    "Log" => .log,
    "Redirect" => .redirect,
    _ => throw ArgumentError('Unknown ActionType value: $value'),
  };
}

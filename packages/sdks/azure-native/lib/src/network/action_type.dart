import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the override action to be applied when rule matches.
enum ActionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAnomalyScoring("AnomalyScoring"),
  valueAllow("Allow"),
  valueBlock("Block"),
  valueLog("Log"),
  valueJSChallenge("JSChallenge");

  static ActionType fromValue(String value) => switch (value) {
    "AnomalyScoring" => .valueAnomalyScoring,
    "Allow" => .valueAllow,
    "Block" => .valueBlock,
    "Log" => .valueLog,
    "JSChallenge" => .valueJSChallenge,
    _ => throw ArgumentError('Unknown ActionType value: $value'),
  };
}

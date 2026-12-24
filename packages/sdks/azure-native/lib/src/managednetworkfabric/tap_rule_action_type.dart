import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of actions that can be performed.
enum TapRuleActionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDrop("Drop"),
  valueCount("Count"),
  valueLog("Log"),
  valueReplicate("Replicate"),
  valueGoto("Goto"),
  valueRedirect("Redirect"),
  valueMirror("Mirror");

  static TapRuleActionType fromValue(String value) => switch (value) {
    "Drop" => .valueDrop,
    "Count" => .valueCount,
    "Log" => .valueLog,
    "Replicate" => .valueReplicate,
    "Goto" => .valueGoto,
    "Redirect" => .valueRedirect,
    "Mirror" => .valueMirror,
    _ => throw ArgumentError('Unknown TapRuleActionType value: $value'),
  };
}

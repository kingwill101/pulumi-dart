import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of actions that can be performed.
enum AclActionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDrop("Drop"),
  valueCount("Count"),
  valueLog("Log");

  static AclActionType fromValue(String value) => switch (value) {
    "Drop" => .valueDrop,
    "Count" => .valueCount,
    "Log" => .valueLog,
    _ => throw ArgumentError('Unknown AclActionType value: $value'),
  };
}

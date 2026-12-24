import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of action to take.
enum ActionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAllow("Allow"),
  valueAlert("Alert"),
  valueBlock("Block");

  static ActionType fromValue(String value) => switch (value) {
    "Allow" => .valueAllow,
    "Alert" => .valueAlert,
    "Block" => .valueBlock,
    _ => throw ArgumentError('Unknown ActionType value: $value'),
  };
}

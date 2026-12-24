import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the recovery orchestration group action.
enum RecoveryGroupActionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  manualAction("ManualAction"),
  customRunbook("CustomRunbook");

  static RecoveryGroupActionType fromValue(String value) => switch (value) {
    "ManualAction" => .manualAction,
    "CustomRunbook" => .customRunbook,
    _ => throw ArgumentError('Unknown RecoveryGroupActionType value: $value'),
  };
}

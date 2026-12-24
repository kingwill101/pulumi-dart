import 'package:pulumi/pulumi.dart' as pulumi;

/// Storage target operational state.
enum OperationalStateType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueReady("Ready"),
  valueBusy("Busy"),
  valueSuspended("Suspended"),
  valueFlushing("Flushing");

  static OperationalStateType fromValue(String value) => switch (value) {
    "Ready" => .valueReady,
    "Busy" => .valueBusy,
    "Suspended" => .valueSuspended,
    "Flushing" => .valueFlushing,
    _ => throw ArgumentError('Unknown OperationalStateType value: $value'),
  };
}

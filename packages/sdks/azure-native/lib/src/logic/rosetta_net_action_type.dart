import 'package:pulumi/pulumi.dart' as pulumi;

/// The value indicating whether the RosettaNet PIP is used for a single action.
enum RosettaNetActionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueSingleAction("SingleAction"),
  valueDoubleAction("DoubleAction");

  static RosettaNetActionType fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "SingleAction" => .valueSingleAction,
    "DoubleAction" => .valueDoubleAction,
    _ => throw ArgumentError('Unknown RosettaNetActionType value: $value'),
  };
}

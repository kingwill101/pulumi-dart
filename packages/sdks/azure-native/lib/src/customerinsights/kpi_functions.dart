import 'package:pulumi/pulumi.dart' as pulumi;

/// The computation function for the KPI.
enum KpiFunctions(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSum("Sum"),
  valueAvg("Avg"),
  valueMin("Min"),
  valueMax("Max"),
  valueLast("Last"),
  valueCount("Count"),
  valueNone("None"),
  valueCountDistinct("CountDistinct");

  static KpiFunctions fromValue(String value) => switch (value) {
    "Sum" => .valueSum,
    "Avg" => .valueAvg,
    "Min" => .valueMin,
    "Max" => .valueMax,
    "Last" => .valueLast,
    "Count" => .valueCount,
    "None" => .valueNone,
    "CountDistinct" => .valueCountDistinct,
    _ => throw ArgumentError('Unknown KpiFunctions value: $value'),
  };
}

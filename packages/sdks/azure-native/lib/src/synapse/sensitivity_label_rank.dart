import 'package:pulumi/pulumi.dart' as pulumi;

enum SensitivityLabelRank(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueLow("Low"),
  valueMedium("Medium"),
  valueHigh("High"),
  valueCritical("Critical");

  static SensitivityLabelRank fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "Low" => .valueLow,
    "Medium" => .valueMedium,
    "High" => .valueHigh,
    "Critical" => .valueCritical,
    _ => throw ArgumentError('Unknown SensitivityLabelRank value: $value'),
  };
}

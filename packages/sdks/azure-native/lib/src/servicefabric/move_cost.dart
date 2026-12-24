import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the move cost for the service.
enum MoveCost(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueZero("Zero"),
  valueLow("Low"),
  valueMedium("Medium"),
  valueHigh("High");

  static MoveCost fromValue(String value) => switch (value) {
    "Zero" => .valueZero,
    "Low" => .valueLow,
    "Medium" => .valueMedium,
    "High" => .valueHigh,
    _ => throw ArgumentError('Unknown MoveCost value: $value'),
  };
}

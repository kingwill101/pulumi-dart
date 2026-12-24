import 'package:pulumi/pulumi.dart' as pulumi;

/// the scale direction. Whether the scaling action increases or decreases the number of instances.
enum ScaleDirection(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueIncrease("Increase"),
  valueDecrease("Decrease");

  static ScaleDirection fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "Increase" => .valueIncrease,
    "Decrease" => .valueDecrease,
    _ => throw ArgumentError('Unknown ScaleDirection value: $value'),
  };
}

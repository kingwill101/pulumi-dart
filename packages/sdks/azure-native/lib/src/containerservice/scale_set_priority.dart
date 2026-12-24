import 'package:pulumi/pulumi.dart' as pulumi;

/// The Virtual Machine Scale Set priority. If not specified, the default is 'Regular'.
enum ScaleSetPriority(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSpot("Spot"),
  valueRegular("Regular");

  static ScaleSetPriority fromValue(String value) => switch (value) {
    "Spot" => .valueSpot,
    "Regular" => .valueRegular,
    _ => throw ArgumentError('Unknown ScaleSetPriority value: $value'),
  };
}

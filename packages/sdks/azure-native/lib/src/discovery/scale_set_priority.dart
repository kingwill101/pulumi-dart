import 'package:pulumi/pulumi.dart' as pulumi;

/// The Virtual Machine Scale Set priority. If not specified, the default is 'Regular'.
enum ScaleSetPriority(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  regular("Regular"),
  spot("Spot");

  static ScaleSetPriority fromValue(String value) => switch (value) {
    "Regular" => .regular,
    "Spot" => .spot,
    _ => throw ArgumentError('Unknown ScaleSetPriority value: $value'),
  };
}

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the mode of the Order item.
enum OrderMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  default_("Default"),
  doNotFulfill("DoNotFulfill");

  static OrderMode fromValue(String value) => switch (value) {
    "Default" => .default_,
    "DoNotFulfill" => .doNotFulfill,
    _ => throw ArgumentError('Unknown OrderMode value: $value'),
  };
}

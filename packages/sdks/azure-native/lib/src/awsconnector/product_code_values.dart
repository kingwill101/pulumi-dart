import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum ProductCodeValues(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  devpay("devpay"),
  marketplace("marketplace");

  static ProductCodeValues fromValue(String value) => switch (value) {
    "devpay" => .devpay,
    "marketplace" => .marketplace,
    _ => throw ArgumentError('Unknown ProductCodeValues value: $value'),
  };
}

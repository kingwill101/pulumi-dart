import 'package:pulumi/pulumi.dart' as pulumi;

/// Order item type.
enum OrderItemType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  purchase("Purchase"),
  rental("Rental"),
  external("External");

  static OrderItemType fromValue(String value) => switch (value) {
    "Purchase" => .purchase,
    "Rental" => .rental,
    "External" => .external,
    _ => throw ArgumentError('Unknown OrderItemType value: $value'),
  };
}

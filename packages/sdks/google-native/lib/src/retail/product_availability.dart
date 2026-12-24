import 'package:pulumi/pulumi.dart' as pulumi;

/// The online availability of the Product. Default to Availability.IN_STOCK. Corresponding properties: Google Merchant Center property [availability](https://support.google.com/merchants/answer/6324448). Schema.org property [Offer.availability](https://schema.org/availability).
enum ProductAvailability(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  availabilityUnspecified("AVAILABILITY_UNSPECIFIED"),
  inStock("IN_STOCK"),
  outOfStock("OUT_OF_STOCK"),
  preorder("PREORDER"),
  backorder("BACKORDER");

  static ProductAvailability fromValue(String value) => switch (value) {
    "AVAILABILITY_UNSPECIFIED" => .availabilityUnspecified,
    "IN_STOCK" => .inStock,
    "OUT_OF_STOCK" => .outOfStock,
    "PREORDER" => .preorder,
    "BACKORDER" => .backorder,
    _ => throw ArgumentError('Unknown ProductAvailability value: $value'),
  };
}

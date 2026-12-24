import 'package:pulumi/pulumi.dart' as pulumi;

/// The online availability of the Product. Default to Availability.IN_STOCK. Corresponding properties: Google Merchant Center property [availability](https://support.google.com/merchants/answer/6324448). Schema.org property [Offer.availability](https://schema.org/availability).
enum ProductAvailabilityRetailV2alpha(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  availabilityUnspecified("AVAILABILITY_UNSPECIFIED"),
  inStock("IN_STOCK"),
  outOfStock("OUT_OF_STOCK"),
  preorder("PREORDER"),
  backorder("BACKORDER");

  static ProductAvailabilityRetailV2alpha fromValue(String value) =>
      switch (value) {
        "AVAILABILITY_UNSPECIFIED" => .availabilityUnspecified,
        "IN_STOCK" => .inStock,
        "OUT_OF_STOCK" => .outOfStock,
        "PREORDER" => .preorder,
        "BACKORDER" => .backorder,
        _ => throw ArgumentError(
          'Unknown ProductAvailabilityRetailV2alpha value: $value',
        ),
      };
}

import 'package:pulumi/pulumi.dart' as pulumi;

/// The customer action on which the discount is applied. Supported values are Purchase, Consume, and Renew. Validation: Required, one of supported values.
enum ApplyDiscountOn(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  purchase("Purchase"),
  consume("Consume"),
  renew("Renew");

  static ApplyDiscountOn fromValue(String value) => switch (value) {
    "Purchase" => .purchase,
    "Consume" => .consume,
    "Renew" => .renew,
    _ => throw ArgumentError('Unknown ApplyDiscountOn value: $value'),
  };
}

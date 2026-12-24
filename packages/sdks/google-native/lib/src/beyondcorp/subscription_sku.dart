import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. SKU of subscription.
enum SubscriptionSku(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  skuUnspecified("SKU_UNSPECIFIED"),
  bceStandardSku("BCE_STANDARD_SKU");

  static SubscriptionSku fromValue(String value) => switch (value) {
    "SKU_UNSPECIFIED" => .skuUnspecified,
    "BCE_STANDARD_SKU" => .bceStandardSku,
    _ => throw ArgumentError('Unknown SubscriptionSku value: $value'),
  };
}

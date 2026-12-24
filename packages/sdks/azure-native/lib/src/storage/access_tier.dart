import 'package:pulumi/pulumi.dart' as pulumi;

/// Required for storage accounts where kind = BlobStorage. The access tier is used for billing. The 'Premium' access tier is the default value for premium block blobs storage account type and it cannot be changed for the premium block blobs storage account type.
enum AccessTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHot("Hot"),
  valueCool("Cool"),
  valuePremium("Premium"),
  valueCold("Cold");

  static AccessTier fromValue(String value) => switch (value) {
    "Hot" => .valueHot,
    "Cool" => .valueCool,
    "Premium" => .valuePremium,
    "Cold" => .valueCold,
    _ => throw ArgumentError('Unknown AccessTier value: $value'),
  };
}

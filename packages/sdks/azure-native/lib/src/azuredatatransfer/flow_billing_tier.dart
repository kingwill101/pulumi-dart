import 'package:pulumi/pulumi.dart' as pulumi;

/// Billing tier for this messaging flow
enum FlowBillingTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBlobTransport("BlobTransport"),
  valueStandard("Standard"),
  valuePremium("Premium");

  static FlowBillingTier fromValue(String value) => switch (value) {
    "BlobTransport" => .valueBlobTransport,
    "Standard" => .valueStandard,
    "Premium" => .valuePremium,
    _ => throw ArgumentError('Unknown FlowBillingTier value: $value'),
  };
}

import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether the Defender plan is enabled on the selected scope. Microsoft Defender for Cloud is provided in two pricing tiers: free and standard. The standard tier offers advanced security capabilities, while the free tier offers basic security features.
enum PricingTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  free("Free"),
  standard("Standard");

  static PricingTier fromValue(String value) => switch (value) {
    "Free" => .free,
    "Standard" => .standard,
    _ => throw ArgumentError('Unknown PricingTier value: $value'),
  };
}

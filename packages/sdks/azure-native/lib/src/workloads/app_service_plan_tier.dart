import 'package:pulumi/pulumi.dart' as pulumi;

/// The App Service plan tier.
enum AppServicePlanTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  elasticPremium("ElasticPremium"),
  premiumV3("PremiumV3");

  static AppServicePlanTier fromValue(String value) => switch (value) {
    "ElasticPremium" => .elasticPremium,
    "PremiumV3" => .premiumV3,
    _ => throw ArgumentError('Unknown AppServicePlanTier value: $value'),
  };
}

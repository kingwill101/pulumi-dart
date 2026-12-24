import 'package:pulumi/pulumi.dart' as pulumi;

enum DeliveryRuleActionParametersType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  deliveryRuleUrlRedirectActionParameters(
    "DeliveryRuleUrlRedirectActionParameters",
  ),
  deliveryRuleUrlSigningActionParameters(
    "DeliveryRuleUrlSigningActionParameters",
  ),
  deliveryRuleOriginGroupOverrideActionParameters(
    "DeliveryRuleOriginGroupOverrideActionParameters",
  ),
  deliveryRuleUrlRewriteActionParameters(
    "DeliveryRuleUrlRewriteActionParameters",
  ),
  deliveryRuleHeaderActionParameters("DeliveryRuleHeaderActionParameters"),
  deliveryRuleCacheExpirationActionParameters(
    "DeliveryRuleCacheExpirationActionParameters",
  ),
  deliveryRuleCacheKeyQueryStringBehaviorActionParameters(
    "DeliveryRuleCacheKeyQueryStringBehaviorActionParameters",
  ),
  deliveryRuleRouteConfigurationOverrideActionParameters(
    "DeliveryRuleRouteConfigurationOverrideActionParameters",
  );

  static DeliveryRuleActionParametersType fromValue(String value) =>
      switch (value) {
        "DeliveryRuleUrlRedirectActionParameters" =>
          .deliveryRuleUrlRedirectActionParameters,
        "DeliveryRuleUrlSigningActionParameters" =>
          .deliveryRuleUrlSigningActionParameters,
        "DeliveryRuleOriginGroupOverrideActionParameters" =>
          .deliveryRuleOriginGroupOverrideActionParameters,
        "DeliveryRuleUrlRewriteActionParameters" =>
          .deliveryRuleUrlRewriteActionParameters,
        "DeliveryRuleHeaderActionParameters" =>
          .deliveryRuleHeaderActionParameters,
        "DeliveryRuleCacheExpirationActionParameters" =>
          .deliveryRuleCacheExpirationActionParameters,
        "DeliveryRuleCacheKeyQueryStringBehaviorActionParameters" =>
          .deliveryRuleCacheKeyQueryStringBehaviorActionParameters,
        "DeliveryRuleRouteConfigurationOverrideActionParameters" =>
          .deliveryRuleRouteConfigurationOverrideActionParameters,
        _ => throw ArgumentError(
          'Unknown DeliveryRuleActionParametersType value: $value',
        ),
      };
}

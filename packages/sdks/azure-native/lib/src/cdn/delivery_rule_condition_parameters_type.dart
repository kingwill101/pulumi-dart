import 'package:pulumi/pulumi.dart' as pulumi;

enum DeliveryRuleConditionParametersType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  deliveryRuleRemoteAddressConditionParameters(
    "DeliveryRuleRemoteAddressConditionParameters",
  ),
  deliveryRuleRequestMethodConditionParameters(
    "DeliveryRuleRequestMethodConditionParameters",
  ),
  deliveryRuleQueryStringConditionParameters(
    "DeliveryRuleQueryStringConditionParameters",
  ),
  deliveryRulePostArgsConditionParameters(
    "DeliveryRulePostArgsConditionParameters",
  ),
  deliveryRuleRequestUriConditionParameters(
    "DeliveryRuleRequestUriConditionParameters",
  ),
  deliveryRuleRequestHeaderConditionParameters(
    "DeliveryRuleRequestHeaderConditionParameters",
  ),
  deliveryRuleRequestBodyConditionParameters(
    "DeliveryRuleRequestBodyConditionParameters",
  ),
  deliveryRuleRequestSchemeConditionParameters(
    "DeliveryRuleRequestSchemeConditionParameters",
  ),
  deliveryRuleUrlPathMatchConditionParameters(
    "DeliveryRuleUrlPathMatchConditionParameters",
  ),
  deliveryRuleUrlFileExtensionMatchConditionParameters(
    "DeliveryRuleUrlFileExtensionMatchConditionParameters",
  ),
  deliveryRuleUrlFilenameConditionParameters(
    "DeliveryRuleUrlFilenameConditionParameters",
  ),
  deliveryRuleHttpVersionConditionParameters(
    "DeliveryRuleHttpVersionConditionParameters",
  ),
  deliveryRuleCookiesConditionParameters(
    "DeliveryRuleCookiesConditionParameters",
  ),
  deliveryRuleIsDeviceConditionParameters(
    "DeliveryRuleIsDeviceConditionParameters",
  ),
  deliveryRuleSocketAddrConditionParameters(
    "DeliveryRuleSocketAddrConditionParameters",
  ),
  deliveryRuleClientPortConditionParameters(
    "DeliveryRuleClientPortConditionParameters",
  ),
  deliveryRuleServerPortConditionParameters(
    "DeliveryRuleServerPortConditionParameters",
  ),
  deliveryRuleHostNameConditionParameters(
    "DeliveryRuleHostNameConditionParameters",
  ),
  deliveryRuleSslProtocolConditionParameters(
    "DeliveryRuleSslProtocolConditionParameters",
  );

  static DeliveryRuleConditionParametersType fromValue(String value) =>
      switch (value) {
        "DeliveryRuleRemoteAddressConditionParameters" =>
          .deliveryRuleRemoteAddressConditionParameters,
        "DeliveryRuleRequestMethodConditionParameters" =>
          .deliveryRuleRequestMethodConditionParameters,
        "DeliveryRuleQueryStringConditionParameters" =>
          .deliveryRuleQueryStringConditionParameters,
        "DeliveryRulePostArgsConditionParameters" =>
          .deliveryRulePostArgsConditionParameters,
        "DeliveryRuleRequestUriConditionParameters" =>
          .deliveryRuleRequestUriConditionParameters,
        "DeliveryRuleRequestHeaderConditionParameters" =>
          .deliveryRuleRequestHeaderConditionParameters,
        "DeliveryRuleRequestBodyConditionParameters" =>
          .deliveryRuleRequestBodyConditionParameters,
        "DeliveryRuleRequestSchemeConditionParameters" =>
          .deliveryRuleRequestSchemeConditionParameters,
        "DeliveryRuleUrlPathMatchConditionParameters" =>
          .deliveryRuleUrlPathMatchConditionParameters,
        "DeliveryRuleUrlFileExtensionMatchConditionParameters" =>
          .deliveryRuleUrlFileExtensionMatchConditionParameters,
        "DeliveryRuleUrlFilenameConditionParameters" =>
          .deliveryRuleUrlFilenameConditionParameters,
        "DeliveryRuleHttpVersionConditionParameters" =>
          .deliveryRuleHttpVersionConditionParameters,
        "DeliveryRuleCookiesConditionParameters" =>
          .deliveryRuleCookiesConditionParameters,
        "DeliveryRuleIsDeviceConditionParameters" =>
          .deliveryRuleIsDeviceConditionParameters,
        "DeliveryRuleSocketAddrConditionParameters" =>
          .deliveryRuleSocketAddrConditionParameters,
        "DeliveryRuleClientPortConditionParameters" =>
          .deliveryRuleClientPortConditionParameters,
        "DeliveryRuleServerPortConditionParameters" =>
          .deliveryRuleServerPortConditionParameters,
        "DeliveryRuleHostNameConditionParameters" =>
          .deliveryRuleHostNameConditionParameters,
        "DeliveryRuleSslProtocolConditionParameters" =>
          .deliveryRuleSslProtocolConditionParameters,
        _ => throw ArgumentError(
          'Unknown DeliveryRuleConditionParametersType value: $value',
        ),
      };
}

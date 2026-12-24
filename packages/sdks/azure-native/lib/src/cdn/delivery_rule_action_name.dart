import 'package:pulumi/pulumi.dart' as pulumi;

/// The name of the action for the delivery rule.
enum DeliveryRuleActionName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  cacheExpiration("CacheExpiration"),
  cacheKeyQueryString("CacheKeyQueryString"),
  modifyRequestHeader("ModifyRequestHeader"),
  modifyResponseHeader("ModifyResponseHeader"),
  urlRedirect("UrlRedirect"),
  urlRewrite("UrlRewrite"),
  urlSigning("UrlSigning"),
  originGroupOverride("OriginGroupOverride"),
  routeConfigurationOverride("RouteConfigurationOverride");

  static DeliveryRuleActionName fromValue(String value) => switch (value) {
    "CacheExpiration" => .cacheExpiration,
    "CacheKeyQueryString" => .cacheKeyQueryString,
    "ModifyRequestHeader" => .modifyRequestHeader,
    "ModifyResponseHeader" => .modifyResponseHeader,
    "UrlRedirect" => .urlRedirect,
    "UrlRewrite" => .urlRewrite,
    "UrlSigning" => .urlSigning,
    "OriginGroupOverride" => .originGroupOverride,
    "RouteConfigurationOverride" => .routeConfigurationOverride,
    _ => throw ArgumentError('Unknown DeliveryRuleActionName value: $value'),
  };
}

import 'package:pulumi/pulumi.dart' as pulumi;

/// Tier of an application gateway.
enum ApplicationGatewayTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandard("Standard"),
  valueWAF("WAF"),
  valueStandardV2("Standard_v2"),
  valueWAFV2("WAF_v2"),
  valueBasic("Basic");

  static ApplicationGatewayTier fromValue(String value) => switch (value) {
    "Standard" => .valueStandard,
    "WAF" => .valueWAF,
    "Standard_v2" => .valueStandardV2,
    "WAF_v2" => .valueWAFV2,
    "Basic" => .valueBasic,
    _ => throw ArgumentError('Unknown ApplicationGatewayTier value: $value'),
  };
}

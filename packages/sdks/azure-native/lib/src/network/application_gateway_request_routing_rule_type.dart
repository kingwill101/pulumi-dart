import 'package:pulumi/pulumi.dart' as pulumi;

/// Rule type.
enum ApplicationGatewayRequestRoutingRuleType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBasic("Basic"),
  valuePathBasedRouting("PathBasedRouting");

  static ApplicationGatewayRequestRoutingRuleType fromValue(String value) =>
      switch (value) {
        "Basic" => .valueBasic,
        "PathBasedRouting" => .valuePathBasedRouting,
        _ => throw ArgumentError(
          'Unknown ApplicationGatewayRequestRoutingRuleType value: $value',
        ),
      };
}

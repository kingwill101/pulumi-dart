import 'package:pulumi/pulumi.dart' as pulumi;

/// Web application firewall mode.
enum ApplicationGatewayFirewallMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDetection("Detection"),
  valuePrevention("Prevention");

  static ApplicationGatewayFirewallMode fromValue(String value) =>
      switch (value) {
        "Detection" => .valueDetection,
        "Prevention" => .valuePrevention,
        _ => throw ArgumentError(
          'Unknown ApplicationGatewayFirewallMode value: $value',
        ),
      };
}

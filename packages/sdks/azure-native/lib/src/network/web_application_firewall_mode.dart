import 'package:pulumi/pulumi.dart' as pulumi;

/// The mode of the policy.
enum WebApplicationFirewallMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePrevention("Prevention"),
  valueDetection("Detection");

  static WebApplicationFirewallMode fromValue(String value) => switch (value) {
    "Prevention" => .valuePrevention,
    "Detection" => .valueDetection,
    _ => throw ArgumentError(
      'Unknown WebApplicationFirewallMode value: $value',
    ),
  };
}

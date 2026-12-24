import 'package:pulumi/pulumi.dart' as pulumi;

/// Protocol type.
enum FirewallPolicyRuleApplicationProtocolType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHttp("Http"),
  valueHttps("Https");

  static FirewallPolicyRuleApplicationProtocolType fromValue(String value) =>
      switch (value) {
        "Http" => .valueHttp,
        "Https" => .valueHttps,
        _ => throw ArgumentError(
          'Unknown FirewallPolicyRuleApplicationProtocolType value: $value',
        ),
      };
}

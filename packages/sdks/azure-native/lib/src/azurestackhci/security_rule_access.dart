import 'package:pulumi/pulumi.dart' as pulumi;

/// The network traffic is allowed or denied.
enum SecurityRuleAccess(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  allow("Allow"),
  deny("Deny");

  static SecurityRuleAccess fromValue(String value) => switch (value) {
    "Allow" => .allow,
    "Deny" => .deny,
    _ => throw ArgumentError('Unknown SecurityRuleAccess value: $value'),
  };
}

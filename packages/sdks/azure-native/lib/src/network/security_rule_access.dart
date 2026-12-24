import 'package:pulumi/pulumi.dart' as pulumi;

/// The network traffic is allowed or denied.
enum SecurityRuleAccess(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAllow("Allow"),
  valueDeny("Deny");

  static SecurityRuleAccess fromValue(String value) => switch (value) {
    "Allow" => .valueAllow,
    "Deny" => .valueDeny,
    _ => throw ArgumentError('Unknown SecurityRuleAccess value: $value'),
  };
}

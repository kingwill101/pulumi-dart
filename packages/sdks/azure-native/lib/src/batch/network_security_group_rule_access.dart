import 'package:pulumi/pulumi.dart' as pulumi;

/// The action that should be taken for a specified IP address, subnet range or tag.
enum NetworkSecurityGroupRuleAccess(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  allow("Allow"),
  deny("Deny");

  static NetworkSecurityGroupRuleAccess fromValue(String value) =>
      switch (value) {
        "Allow" => .allow,
        "Deny" => .deny,
        _ => throw ArgumentError(
          'Unknown NetworkSecurityGroupRuleAccess value: $value',
        ),
      };
}

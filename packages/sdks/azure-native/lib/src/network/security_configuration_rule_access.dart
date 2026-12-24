import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates the access allowed for this particular rule
enum SecurityConfigurationRuleAccess(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAllow("Allow"),
  valueDeny("Deny"),
  valueAlwaysAllow("AlwaysAllow");

  static SecurityConfigurationRuleAccess fromValue(String value) =>
      switch (value) {
        "Allow" => .valueAllow,
        "Deny" => .valueDeny,
        "AlwaysAllow" => .valueAlwaysAllow,
        _ => throw ArgumentError(
          'Unknown SecurityConfigurationRuleAccess value: $value',
        ),
      };
}

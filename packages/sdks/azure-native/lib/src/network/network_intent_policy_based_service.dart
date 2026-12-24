import 'package:pulumi/pulumi.dart' as pulumi;

/// Network intent policy based services.
enum NetworkIntentPolicyBasedService(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueAll("All"),
  valueAllowRulesOnly("AllowRulesOnly");

  static NetworkIntentPolicyBasedService fromValue(String value) =>
      switch (value) {
        "None" => .valueNone,
        "All" => .valueAll,
        "AllowRulesOnly" => .valueAllowRulesOnly,
        _ => throw ArgumentError(
          'Unknown NetworkIntentPolicyBasedService value: $value',
        ),
      };
}

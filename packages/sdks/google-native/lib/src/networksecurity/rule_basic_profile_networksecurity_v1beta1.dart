import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Profile which tells what the primitive action should be.
enum RuleBasicProfileNetworksecurityV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  basicProfileUnspecified("BASIC_PROFILE_UNSPECIFIED"),
  allow("ALLOW"),
  deny("DENY");

  static RuleBasicProfileNetworksecurityV1beta1 fromValue(String value) =>
      switch (value) {
        "BASIC_PROFILE_UNSPECIFIED" => .basicProfileUnspecified,
        "ALLOW" => .allow,
        "DENY" => .deny,
        _ => throw ArgumentError(
          'Unknown RuleBasicProfileNetworksecurityV1beta1 value: $value',
        ),
      };
}

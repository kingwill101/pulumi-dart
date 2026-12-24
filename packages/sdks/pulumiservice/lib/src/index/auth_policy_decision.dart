import 'package:pulumi/pulumi.dart' as pulumi;

enum AuthPolicyDecision(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDeny("deny"),
  valueAllow("allow");

  static AuthPolicyDecision fromValue(String value) => switch (value) {
    "deny" => .valueDeny,
    "allow" => .valueAllow,
    _ => throw ArgumentError('Unknown AuthPolicyDecision value: $value'),
  };
}

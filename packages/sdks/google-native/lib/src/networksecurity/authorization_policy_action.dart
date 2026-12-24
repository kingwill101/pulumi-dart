import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The action to take when a rule match is found. Possible values are "ALLOW" or "DENY".
enum AuthorizationPolicyAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  actionUnspecified("ACTION_UNSPECIFIED"),
  allow("ALLOW"),
  deny("DENY");

  static AuthorizationPolicyAction fromValue(String value) => switch (value) {
    "ACTION_UNSPECIFIED" => .actionUnspecified,
    "ALLOW" => .allow,
    "DENY" => .deny,
    _ => throw ArgumentError('Unknown AuthorizationPolicyAction value: $value'),
  };
}

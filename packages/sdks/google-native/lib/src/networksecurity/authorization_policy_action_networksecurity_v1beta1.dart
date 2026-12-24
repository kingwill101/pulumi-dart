import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The action to take when a rule match is found. Possible values are "ALLOW" or "DENY".
enum AuthorizationPolicyActionNetworksecurityV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  actionUnspecified("ACTION_UNSPECIFIED"),
  allow("ALLOW"),
  deny("DENY");

  static AuthorizationPolicyActionNetworksecurityV1beta1 fromValue(
    String value,
  ) => switch (value) {
    "ACTION_UNSPECIFIED" => .actionUnspecified,
    "ALLOW" => .allow,
    "DENY" => .deny,
    _ => throw ArgumentError(
      'Unknown AuthorizationPolicyActionNetworksecurityV1beta1 value: $value',
    ),
  };
}

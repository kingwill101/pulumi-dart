import 'package:pulumi/pulumi.dart' as pulumi;

enum AuthPolicyTokenType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePersonal("personal"),
  valueTeam("team"),
  valueOrganization("organization"),
  valueRunner("runner");

  static AuthPolicyTokenType fromValue(String value) => switch (value) {
    "personal" => .valuePersonal,
    "team" => .valueTeam,
    "organization" => .valueOrganization,
    "runner" => .valueRunner,
    _ => throw ArgumentError('Unknown AuthPolicyTokenType value: $value'),
  };
}

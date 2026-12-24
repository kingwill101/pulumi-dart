import 'package:pulumi/pulumi.dart' as pulumi;

/// The authentication type to use.
enum TeamDeskAuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  basic("Basic"),
  token("Token");

  static TeamDeskAuthenticationType fromValue(String value) => switch (value) {
    "Basic" => .basic,
    "Token" => .token,
    _ => throw ArgumentError(
      'Unknown TeamDeskAuthenticationType value: $value',
    ),
  };
}

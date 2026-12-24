import 'package:pulumi/pulumi.dart' as pulumi;

/// The authentication type to use.
enum ImpalaAuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  anonymous("Anonymous"),
  sASLUsername("SASLUsername"),
  usernameAndPassword("UsernameAndPassword");

  static ImpalaAuthenticationType fromValue(String value) => switch (value) {
    "Anonymous" => .anonymous,
    "SASLUsername" => .sASLUsername,
    "UsernameAndPassword" => .usernameAndPassword,
    _ => throw ArgumentError('Unknown ImpalaAuthenticationType value: $value'),
  };
}

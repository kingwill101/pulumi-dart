import 'package:pulumi/pulumi.dart' as pulumi;

/// The method to authenticate the user of the client at the server.
enum AuthenticationMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  anonymous("Anonymous"),
  certificate("Certificate"),
  usernamePassword("UsernamePassword");

  static AuthenticationMethod fromValue(String value) => switch (value) {
    "Anonymous" => .anonymous,
    "Certificate" => .certificate,
    "UsernamePassword" => .usernamePassword,
    _ => throw ArgumentError('Unknown AuthenticationMethod value: $value'),
  };
}

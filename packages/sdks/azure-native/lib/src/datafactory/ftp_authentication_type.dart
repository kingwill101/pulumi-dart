import 'package:pulumi/pulumi.dart' as pulumi;

/// The authentication type to be used to connect to the FTP server.
enum FtpAuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  basic("Basic"),
  anonymous("Anonymous");

  static FtpAuthenticationType fromValue(String value) => switch (value) {
    "Basic" => .basic,
    "Anonymous" => .anonymous,
    _ => throw ArgumentError('Unknown FtpAuthenticationType value: $value'),
  };
}

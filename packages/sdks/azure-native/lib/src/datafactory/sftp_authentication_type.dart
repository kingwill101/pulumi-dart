import 'package:pulumi/pulumi.dart' as pulumi;

/// The authentication type to be used to connect to the FTP server.
enum SftpAuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  basic("Basic"),
  sshPublicKey("SshPublicKey"),
  multiFactor("MultiFactor");

  static SftpAuthenticationType fromValue(String value) => switch (value) {
    "Basic" => .basic,
    "SshPublicKey" => .sshPublicKey,
    "MultiFactor" => .multiFactor,
    _ => throw ArgumentError('Unknown SftpAuthenticationType value: $value'),
  };
}

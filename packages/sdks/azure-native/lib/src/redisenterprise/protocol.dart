import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies whether redis clients can connect using TLS-encrypted or plaintext redis protocols. Default is TLS-encrypted.
enum Protocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEncrypted("Encrypted"),
  valuePlaintext("Plaintext");

  static Protocol fromValue(String value) => switch (value) {
    "Encrypted" => .valueEncrypted,
    "Plaintext" => .valuePlaintext,
    _ => throw ArgumentError('Unknown Protocol value: $value'),
  };
}

import 'package:pulumi/pulumi.dart' as pulumi;

/// The output format of the private key. The default value is `TYPE_GOOGLE_CREDENTIALS_FILE`, which is the Google Credentials File format.
enum KeyPrivateKeyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  typePkcs12File("TYPE_PKCS12_FILE"),
  typeGoogleCredentialsFile("TYPE_GOOGLE_CREDENTIALS_FILE");

  static KeyPrivateKeyType fromValue(String value) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "TYPE_PKCS12_FILE" => .typePkcs12File,
    "TYPE_GOOGLE_CREDENTIALS_FILE" => .typeGoogleCredentialsFile,
    _ => throw ArgumentError('Unknown KeyPrivateKeyType value: $value'),
  };
}

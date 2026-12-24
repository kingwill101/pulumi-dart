import 'package:pulumi/pulumi.dart' as pulumi;

/// Specify the crypto provider being used (commoncrypto/openssl). If this argument is not provided, it is automatically determined by searching in the configuration files.
enum SslCryptoProvider(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCommoncrypto("commoncrypto"),
  valueOpenssl("openssl");

  static SslCryptoProvider fromValue(String value) => switch (value) {
    "commoncrypto" => .valueCommoncrypto,
    "openssl" => .valueOpenssl,
    _ => throw ArgumentError('Unknown SslCryptoProvider value: $value'),
  };
}

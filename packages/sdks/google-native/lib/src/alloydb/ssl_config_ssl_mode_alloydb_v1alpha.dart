import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. SSL mode. Specifies client-server SSL/TLS connection behavior.
enum SslConfigSslModeAlloydbV1alpha(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sslModeUnspecified("SSL_MODE_UNSPECIFIED"),
  sslModeAllow("SSL_MODE_ALLOW"),
  sslModeRequire("SSL_MODE_REQUIRE"),
  sslModeVerifyCa("SSL_MODE_VERIFY_CA"),
  allowUnencryptedAndEncrypted("ALLOW_UNENCRYPTED_AND_ENCRYPTED"),
  encryptedOnly("ENCRYPTED_ONLY");

  static SslConfigSslModeAlloydbV1alpha fromValue(String value) =>
      switch (value) {
        "SSL_MODE_UNSPECIFIED" => .sslModeUnspecified,
        "SSL_MODE_ALLOW" => .sslModeAllow,
        "SSL_MODE_REQUIRE" => .sslModeRequire,
        "SSL_MODE_VERIFY_CA" => .sslModeVerifyCa,
        "ALLOW_UNENCRYPTED_AND_ENCRYPTED" => .allowUnencryptedAndEncrypted,
        "ENCRYPTED_ONLY" => .encryptedOnly,
        _ => throw ArgumentError(
          'Unknown SslConfigSslModeAlloydbV1alpha value: $value',
        ),
      };
}

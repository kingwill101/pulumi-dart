import 'package:pulumi/pulumi.dart' as pulumi;

enum AfdCustomizedCipherSuiteForTls13(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  tLSAES128GCMSHA256("TLS_AES_128_GCM_SHA256"),
  tLSAES256GCMSHA384("TLS_AES_256_GCM_SHA384");

  static AfdCustomizedCipherSuiteForTls13 fromValue(String value) =>
      switch (value) {
        "TLS_AES_128_GCM_SHA256" => .tLSAES128GCMSHA256,
        "TLS_AES_256_GCM_SHA384" => .tLSAES256GCMSHA384,
        _ => throw ArgumentError(
          'Unknown AfdCustomizedCipherSuiteForTls13 value: $value',
        ),
      };
}

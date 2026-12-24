import 'package:pulumi/pulumi.dart' as pulumi;

enum AfdCustomizedCipherSuiteForTls12(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  eCDHERSAAES128GCMSHA256("ECDHE_RSA_AES128_GCM_SHA256"),
  eCDHERSAAES256GCMSHA384("ECDHE_RSA_AES256_GCM_SHA384"),
  dHERSAAES256GCMSHA384("DHE_RSA_AES256_GCM_SHA384"),
  dHERSAAES128GCMSHA256("DHE_RSA_AES128_GCM_SHA256"),
  eCDHERSAAES128SHA256("ECDHE_RSA_AES128_SHA256"),
  eCDHERSAAES256SHA384("ECDHE_RSA_AES256_SHA384");

  static AfdCustomizedCipherSuiteForTls12 fromValue(String value) =>
      switch (value) {
        "ECDHE_RSA_AES128_GCM_SHA256" => .eCDHERSAAES128GCMSHA256,
        "ECDHE_RSA_AES256_GCM_SHA384" => .eCDHERSAAES256GCMSHA384,
        "DHE_RSA_AES256_GCM_SHA384" => .dHERSAAES256GCMSHA384,
        "DHE_RSA_AES128_GCM_SHA256" => .dHERSAAES128GCMSHA256,
        "ECDHE_RSA_AES128_SHA256" => .eCDHERSAAES128SHA256,
        "ECDHE_RSA_AES256_SHA384" => .eCDHERSAAES256SHA384,
        _ => throw ArgumentError(
          'Unknown AfdCustomizedCipherSuiteForTls12 value: $value',
        ),
      };
}

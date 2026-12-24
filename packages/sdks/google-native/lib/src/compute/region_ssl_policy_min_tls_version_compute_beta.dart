import 'package:pulumi/pulumi.dart' as pulumi;

/// The minimum version of SSL protocol that can be used by the clients to establish a connection with the load balancer. This can be one of TLS_1_0, TLS_1_1, TLS_1_2.
enum RegionSslPolicyMinTlsVersionComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  tls10("TLS_1_0"),
  tls11("TLS_1_1"),
  tls12("TLS_1_2");

  static RegionSslPolicyMinTlsVersionComputeBeta fromValue(String value) =>
      switch (value) {
        "TLS_1_0" => .tls10,
        "TLS_1_1" => .tls11,
        "TLS_1_2" => .tls12,
        _ => throw ArgumentError(
          'Unknown RegionSslPolicyMinTlsVersionComputeBeta value: $value',
        ),
      };
}

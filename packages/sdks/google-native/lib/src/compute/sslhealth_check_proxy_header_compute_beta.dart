import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the type of proxy header to append before sending data to the backend, either NONE or PROXY_V1. The default is NONE.
enum SSLHealthCheckProxyHeaderComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("NONE"),
  proxyV1("PROXY_V1");

  static SSLHealthCheckProxyHeaderComputeBeta fromValue(String value) =>
      switch (value) {
        "NONE" => .none,
        "PROXY_V1" => .proxyV1,
        _ => throw ArgumentError(
          'Unknown SSLHealthCheckProxyHeaderComputeBeta value: $value',
        ),
      };
}

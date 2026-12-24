import 'package:pulumi/pulumi.dart' as pulumi;

/// cluster_dns indicates which in-cluster DNS provider should be used.
enum DNSConfigClusterDns(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  providerUnspecified("PROVIDER_UNSPECIFIED"),
  platformDefault("PLATFORM_DEFAULT"),
  cloudDns("CLOUD_DNS"),
  kubeDns("KUBE_DNS");

  static DNSConfigClusterDns fromValue(String value) => switch (value) {
    "PROVIDER_UNSPECIFIED" => .providerUnspecified,
    "PLATFORM_DEFAULT" => .platformDefault,
    "CLOUD_DNS" => .cloudDns,
    "KUBE_DNS" => .kubeDns,
    _ => throw ArgumentError('Unknown DNSConfigClusterDns value: $value'),
  };
}

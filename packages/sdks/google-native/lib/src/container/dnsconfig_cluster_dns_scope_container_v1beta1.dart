import 'package:pulumi/pulumi.dart' as pulumi;

/// cluster_dns_scope indicates the scope of access to cluster DNS records.
enum DNSConfigClusterDnsScopeContainerV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dnsScopeUnspecified("DNS_SCOPE_UNSPECIFIED"),
  clusterScope("CLUSTER_SCOPE"),
  vpcScope("VPC_SCOPE");

  static DNSConfigClusterDnsScopeContainerV1beta1 fromValue(String value) =>
      switch (value) {
        "DNS_SCOPE_UNSPECIFIED" => .dnsScopeUnspecified,
        "CLUSTER_SCOPE" => .clusterScope,
        "VPC_SCOPE" => .vpcScope,
        _ => throw ArgumentError(
          'Unknown DNSConfigClusterDnsScopeContainerV1beta1 value: $value',
        ),
      };
}

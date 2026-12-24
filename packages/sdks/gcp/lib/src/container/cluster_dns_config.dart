// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterDnsConfig({
  /// This will enable Cloud DNS additive VPC scope. Must provide a domain name that is unique within the VPC. For this to work `clusterDns = "CLOUD_DNS"` and `clusterDnsScope = "CLUSTER_SCOPE"` must both be set as well.
  final pulumi.Input<String?>? additiveVpcScopeDnsDomain,

  /// Which in-cluster DNS provider should be used. `PROVIDER_UNSPECIFIED` (default) or `PLATFORM_DEFAULT` or `CLOUD_DNS` or `KUBE_DNS`.
  final pulumi.Input<String?>? clusterDns,

  /// The suffix used for all cluster service records.
  final pulumi.Input<String?>? clusterDnsDomain,

  /// The scope of access to cluster DNS records. `DNS_SCOPE_UNSPECIFIED` or `CLUSTER_SCOPE` or `VPC_SCOPE`. If the `clusterDns` field is set to `CLOUD_DNS`, `DNS_SCOPE_UNSPECIFIED` and empty/null behave like `CLUSTER_SCOPE`.
  final pulumi.Input<String?>? clusterDnsScope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additiveVpcScopeDnsDomain': ?additiveVpcScopeDnsDomain,
      'clusterDns': ?clusterDns,
      'clusterDnsDomain': ?clusterDnsDomain,
      'clusterDnsScope': ?clusterDnsScope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additiveVpcScopeDnsDomain: pulumi.decodeOptionalInput(
        map['additiveVpcScopeDnsDomain'],
        pulumi.decodeString,
      ),
      clusterDns: pulumi.decodeOptionalInput(
        map['clusterDns'],
        pulumi.decodeString,
      ),
      clusterDnsDomain: pulumi.decodeOptionalInput(
        map['clusterDnsDomain'],
        pulumi.decodeString,
      ),
      clusterDnsScope: pulumi.decodeOptionalInput(
        map['clusterDnsScope'],
        pulumi.decodeString,
      ),
    );
  }
}

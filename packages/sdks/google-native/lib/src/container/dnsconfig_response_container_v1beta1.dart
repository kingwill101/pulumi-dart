// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// DNSConfig contains the desired set of options for configuring clusterDNS.
class const DNSConfigResponseContainerV1beta1({
  /// cluster_dns indicates which in-cluster DNS provider should be used.
  required final pulumi.Input<String> clusterDns,

  /// cluster_dns_domain is the suffix used for all cluster service records.
  required final pulumi.Input<String> clusterDnsDomain,

  /// cluster_dns_scope indicates the scope of access to cluster DNS records.
  required final pulumi.Input<String> clusterDnsScope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterDns': clusterDns,
      'clusterDnsDomain': clusterDnsDomain,
      'clusterDnsScope': clusterDnsScope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterDns: pulumi.decodeInput(map['clusterDns'], pulumi.decodeString),
      clusterDnsDomain: pulumi.decodeInput(
        map['clusterDnsDomain'],
        pulumi.decodeString,
      ),
      clusterDnsScope: pulumi.decodeInput(
        map['clusterDnsScope'],
        pulumi.decodeString,
      ),
    );
  }
}

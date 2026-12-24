// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dnsconfig_cluster_dns.dart';
import 'dnsconfig_cluster_dns_scope.dart';

/// DNSConfig contains the desired set of options for configuring clusterDNS.
class const DNSConfig({
  /// cluster_dns indicates which in-cluster DNS provider should be used.
  final pulumi.Input<DNSConfigClusterDns?>? clusterDns,

  /// cluster_dns_domain is the suffix used for all cluster service records.
  final pulumi.Input<String?>? clusterDnsDomain,

  /// cluster_dns_scope indicates the scope of access to cluster DNS records.
  final pulumi.Input<DNSConfigClusterDnsScope?>? clusterDnsScope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterDns':
          ?pulumi.Input.mapOptionalInputValue<DNSConfigClusterDns, String>(
            clusterDns,
            (value) => value.wireValue,
          ),
      'clusterDnsDomain': ?clusterDnsDomain,
      'clusterDnsScope':
          ?pulumi.Input.mapOptionalInputValue<DNSConfigClusterDnsScope, String>(
            clusterDnsScope,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterDns: pulumi.decodeEnumOptionalInput(
        map['clusterDns'],
        DNSConfigClusterDns.fromValue,
      ),
      clusterDnsDomain: pulumi.decodeOptionalInput(
        map['clusterDnsDomain'],
        pulumi.decodeString,
      ),
      clusterDnsScope: pulumi.decodeEnumOptionalInput(
        map['clusterDnsScope'],
        DNSConfigClusterDnsScope.fromValue,
      ),
    );
  }
}

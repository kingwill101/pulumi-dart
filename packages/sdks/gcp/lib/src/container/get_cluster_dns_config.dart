// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterDnsConfig({
  /// Enable additive VPC scope DNS in a GKE cluster.
  required final pulumi.Input<String> additiveVpcScopeDnsDomain,

  /// Which in-cluster DNS provider should be used.
  required final pulumi.Input<String> clusterDns,

  /// The suffix used for all cluster service records.
  required final pulumi.Input<String> clusterDnsDomain,

  /// The scope of access to cluster DNS records.
  required final pulumi.Input<String> clusterDnsScope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additiveVpcScopeDnsDomain': additiveVpcScopeDnsDomain,
      'clusterDns': clusterDns,
      'clusterDnsDomain': clusterDnsDomain,
      'clusterDnsScope': clusterDnsScope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additiveVpcScopeDnsDomain: pulumi.decodeInput(
        map['additiveVpcScopeDnsDomain'],
        pulumi.decodeString,
      ),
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

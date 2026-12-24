// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_kubernetes_network_config_elastic_load_balancing.dart';

class const GetClusterKubernetesNetworkConfig({
  /// Contains Elastic Load Balancing configuration for EKS Auto Mode enabled cluster.
  required final pulumi.Input<
    List<GetClusterKubernetesNetworkConfigElasticLoadBalancing>
  >
  elasticLoadBalancings,

  /// `ipv4` or `ipv6`.
  required final pulumi.Input<String> ipFamily,

  /// The CIDR block to assign Kubernetes pod and service IP addresses from if `ipv4` was specified when the cluster was created.
  required final pulumi.Input<String> serviceIpv4Cidr,

  /// The CIDR block to assign Kubernetes pod and service IP addresses from if `ipv6` was specified when the cluster was created. Kubernetes assigns service addresses from the unique local address range (fc00::/7) because you can't specify a custom IPv6 CIDR block when you create the cluster.
  required final pulumi.Input<String> serviceIpv6Cidr,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elasticLoadBalancings':
          pulumi.Input.mapInputValue<
            List<GetClusterKubernetesNetworkConfigElasticLoadBalancing>,
            List<Map<String, dynamic>>
          >(
            elasticLoadBalancings,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterKubernetesNetworkConfigElasticLoadBalancing,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipFamily': ipFamily,
      'serviceIpv4Cidr': serviceIpv4Cidr,
      'serviceIpv6Cidr': serviceIpv6Cidr,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elasticLoadBalancings: pulumi.decodeInput(
        map['elasticLoadBalancings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterKubernetesNetworkConfigElasticLoadBalancing.fromMap,
        ),
      ),
      ipFamily: pulumi.decodeInput(map['ipFamily'], pulumi.decodeString),
      serviceIpv4Cidr: pulumi.decodeInput(
        map['serviceIpv4Cidr'],
        pulumi.decodeString,
      ),
      serviceIpv6Cidr: pulumi.decodeInput(
        map['serviceIpv6Cidr'],
        pulumi.decodeString,
      ),
    );
  }
}

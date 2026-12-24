// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'attached_network_configuration.dart';
import 'bgp_service_load_balancer_configuration.dart';
import 'l2_service_load_balancer_configuration.dart';

class const NetworkConfiguration({
  /// The configuration of networks being attached to the cluster for use by the workloads that run on this Kubernetes cluster.
  final pulumi.Input<AttachedNetworkConfiguration?>?
  attachedNetworkConfiguration,

  /// The configuration of the BGP service load balancer for this Kubernetes cluster. A maximum of one service load balancer may be specified, either Layer 2 or BGP.
  final pulumi.Input<BgpServiceLoadBalancerConfiguration?>?
  bgpServiceLoadBalancerConfiguration,

  /// The resource ID of the associated Cloud Services network.
  required final pulumi.Input<String> cloudServicesNetworkId,

  /// The resource ID of the Layer 3 network that is used for creation of the Container Networking Interface network.
  required final pulumi.Input<String> cniNetworkId,

  /// The IP address assigned to the Kubernetes DNS service. It must be within the Kubernetes service address range specified in service CIDR.
  final pulumi.Input<String?>? dnsServiceIp,

  /// The configuration of the Layer 2 service load balancer for this Kubernetes cluster. A maximum of one service load balancer may be specified, either Layer 2 or BGP.
  final pulumi.Input<L2ServiceLoadBalancerConfiguration?>?
  l2ServiceLoadBalancerConfiguration,

  /// The CIDR notation IP ranges from which to assign pod IPs. One IPv4 CIDR is expected for single-stack networking. Two CIDRs, one for each IP family (IPv4/IPv6), is expected for dual-stack networking.
  final pulumi.Input<List<String>?>? podCidrs,

  /// The CIDR notation IP ranges from which to assign service IPs. One IPv4 CIDR is expected for single-stack networking. Two CIDRs, one for each IP family (IPv4/IPv6), is expected for dual-stack networking.
  final pulumi.Input<List<String>?>? serviceCidrs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachedNetworkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AttachedNetworkConfiguration,
            Map<String, dynamic>
          >(attachedNetworkConfiguration, (value) => value.toMap()),
      'bgpServiceLoadBalancerConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            BgpServiceLoadBalancerConfiguration,
            Map<String, dynamic>
          >(bgpServiceLoadBalancerConfiguration, (value) => value.toMap()),
      'cloudServicesNetworkId': cloudServicesNetworkId,
      'cniNetworkId': cniNetworkId,
      'dnsServiceIp': ?dnsServiceIp,
      'l2ServiceLoadBalancerConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            L2ServiceLoadBalancerConfiguration,
            Map<String, dynamic>
          >(l2ServiceLoadBalancerConfiguration, (value) => value.toMap()),
      'podCidrs': ?podCidrs,
      'serviceCidrs': ?serviceCidrs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachedNetworkConfiguration: pulumi.decodeOptionalObjectInput(
        map['attachedNetworkConfiguration'],
        AttachedNetworkConfiguration.fromMap,
      ),
      bgpServiceLoadBalancerConfiguration: pulumi.decodeOptionalObjectInput(
        map['bgpServiceLoadBalancerConfiguration'],
        BgpServiceLoadBalancerConfiguration.fromMap,
      ),
      cloudServicesNetworkId: pulumi.decodeInput(
        map['cloudServicesNetworkId'],
        pulumi.decodeString,
      ),
      cniNetworkId: pulumi.decodeInput(
        map['cniNetworkId'],
        pulumi.decodeString,
      ),
      dnsServiceIp: pulumi.decodeOptionalInput(
        map['dnsServiceIp'],
        pulumi.decodeString,
      ),
      l2ServiceLoadBalancerConfiguration: pulumi.decodeOptionalObjectInput(
        map['l2ServiceLoadBalancerConfiguration'],
        L2ServiceLoadBalancerConfiguration.fromMap,
      ),
      podCidrs: pulumi.decodeOptionalInput(
        map['podCidrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serviceCidrs: pulumi.decodeOptionalInput(
        map['serviceCidrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bgp_advertisement_response.dart';
import 'ip_address_pool_response.dart';
import 'service_load_balancer_bgp_peer_response.dart';

class BgpServiceLoadBalancerConfigurationResponse {
  /// The association of IP address pools to the communities and peers, allowing for announcement of IPs.
  final pulumi.Input<List<BgpAdvertisementResponse>?>? bgpAdvertisements;

  /// The list of additional BgpPeer entities that the Kubernetes cluster will peer with. All peering must be explicitly defined.
  final pulumi.Input<List<ServiceLoadBalancerBgpPeerResponse>?>? bgpPeers;

  /// The indicator to specify if the load balancer peers with the network fabric.
  final pulumi.Input<String?>? fabricPeeringEnabled;

  /// The list of pools of IP addresses that can be allocated to load balancer services.
  final pulumi.Input<List<IpAddressPoolResponse>?>? ipAddressPools;

  /// Creates a new [BgpServiceLoadBalancerConfigurationResponse].
  /// [bgpAdvertisements] The association of IP address pools to the communities and peers, allowing for announcement of IPs.
  /// [bgpPeers] The list of additional BgpPeer entities that the Kubernetes cluster will peer with. All peering must be explicitly defined.
  /// [fabricPeeringEnabled] The indicator to specify if the load balancer peers with the network fabric.
  /// [ipAddressPools] The list of pools of IP addresses that can be allocated to load balancer services.
  new({
    this.bgpAdvertisements,
    this.bgpPeers,
    pulumi.Input<String?>? fabricPeeringEnabled,
    this.ipAddressPools,
  }) : fabricPeeringEnabled =
           fabricPeeringEnabled ?? pulumi.Input.fromValue('True');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgpAdvertisements':
          ?pulumi.Input.mapOptionalInputValue<
            List<BgpAdvertisementResponse>,
            List<Map<String, dynamic>>
          >(
            bgpAdvertisements,
            (value) =>
                pulumi.Input.encodeList<
                  BgpAdvertisementResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'bgpPeers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceLoadBalancerBgpPeerResponse>,
            List<Map<String, dynamic>>
          >(
            bgpPeers,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceLoadBalancerBgpPeerResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'fabricPeeringEnabled': ?fabricPeeringEnabled,
      'ipAddressPools':
          ?pulumi.Input.mapOptionalInputValue<
            List<IpAddressPoolResponse>,
            List<Map<String, dynamic>>
          >(
            ipAddressPools,
            (value) =>
                pulumi.Input.encodeList<
                  IpAddressPoolResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bgpAdvertisements: pulumi.decodeOptionalInput(
        map['bgpAdvertisements'],
        (value) =>
            pulumi.decodeObjectList(value, BgpAdvertisementResponse.fromMap),
      ),
      bgpPeers: pulumi.decodeOptionalInput(
        map['bgpPeers'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceLoadBalancerBgpPeerResponse.fromMap,
        ),
      ),
      fabricPeeringEnabled: pulumi.decodeOptionalInput(
        map['fabricPeeringEnabled'],
        pulumi.decodeString,
      ),
      ipAddressPools: pulumi.decodeOptionalInput(
        map['ipAddressPools'],
        (value) =>
            pulumi.decodeObjectList(value, IpAddressPoolResponse.fromMap),
      ),
    );
  }
}

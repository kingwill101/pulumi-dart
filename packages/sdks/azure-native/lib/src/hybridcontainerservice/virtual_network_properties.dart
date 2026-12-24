// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_network_properties_infra_vnet_profile.dart';
import 'virtual_network_properties_vip_pool.dart';
import 'virtual_network_properties_vmip_pool.dart';

/// Properties of the virtual network resource
class const VirtualNetworkProperties({
  /// List of DNS server IP Addresses associated with the network
  final pulumi.Input<List<String>?>? dnsServers,

  /// IP Address of the Gateway associated with the network
  final pulumi.Input<String?>? gateway,
  final pulumi.Input<VirtualNetworkPropertiesInfraVnetProfile?>?
  infraVnetProfile,

  /// IP Address Prefix of the network
  final pulumi.Input<String?>? ipAddressPrefix,

  /// Range of IP Addresses for Kubernetes API Server and services if using HA Proxy load balancer
  final pulumi.Input<List<VirtualNetworkPropertiesVipPool>?>? vipPool,

  /// VLAN Id used by the network
  final pulumi.Input<int?>? vlanID,

  /// Range of IP Addresses for Kubernetes node VMs
  final pulumi.Input<List<VirtualNetworkPropertiesVmipPool>?>? vmipPool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsServers': ?dnsServers,
      'gateway': ?gateway,
      'infraVnetProfile':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetworkPropertiesInfraVnetProfile,
            Map<String, dynamic>
          >(infraVnetProfile, (value) => value.toMap()),
      'ipAddressPrefix': ?ipAddressPrefix,
      'vipPool':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualNetworkPropertiesVipPool>,
            List<Map<String, dynamic>>
          >(
            vipPool,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkPropertiesVipPool,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vlanID': ?vlanID,
      'vmipPool':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualNetworkPropertiesVmipPool>,
            List<Map<String, dynamic>>
          >(
            vmipPool,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkPropertiesVmipPool,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsServers: pulumi.decodeOptionalInput(
        map['dnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      gateway: pulumi.decodeOptionalInput(map['gateway'], pulumi.decodeString),
      infraVnetProfile: pulumi.decodeOptionalObjectInput(
        map['infraVnetProfile'],
        VirtualNetworkPropertiesInfraVnetProfile.fromMap,
      ),
      ipAddressPrefix: pulumi.decodeOptionalInput(
        map['ipAddressPrefix'],
        pulumi.decodeString,
      ),
      vipPool: pulumi.decodeOptionalInput(
        map['vipPool'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNetworkPropertiesVipPool.fromMap,
        ),
      ),
      vlanID: pulumi.decodeOptionalInput(map['vlanID'], pulumi.decodeInt),
      vmipPool: pulumi.decodeOptionalInput(
        map['vmipPool'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNetworkPropertiesVmipPool.fromMap,
        ),
      ),
    );
  }
}

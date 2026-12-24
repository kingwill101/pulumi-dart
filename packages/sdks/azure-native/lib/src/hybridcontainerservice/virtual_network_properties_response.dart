// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_network_properties_response_infra_vnet_profile.dart';
import 'virtual_network_properties_response_status.dart';
import 'virtual_network_properties_response_vip_pool.dart';
import 'virtual_network_properties_response_vmip_pool.dart';

/// Properties of the virtual network resource
class const VirtualNetworkPropertiesResponse({
  /// List of DNS server IP Addresses associated with the network
  final pulumi.Input<List<String>?>? dnsServers,

  /// IP Address of the Gateway associated with the network
  final pulumi.Input<String?>? gateway,
  final pulumi.Input<VirtualNetworkPropertiesResponseInfraVnetProfile?>?
  infraVnetProfile,

  /// IP Address Prefix of the network
  final pulumi.Input<String?>? ipAddressPrefix,
  required final pulumi.Input<String> provisioningState,

  /// Status of the virtual network resource
  required final pulumi.Input<VirtualNetworkPropertiesResponseStatus> status,

  /// Range of IP Addresses for Kubernetes API Server and services if using HA Proxy load balancer
  final pulumi.Input<List<VirtualNetworkPropertiesResponseVipPool>?>? vipPool,

  /// VLAN Id used by the network
  final pulumi.Input<int?>? vlanID,

  /// Range of IP Addresses for Kubernetes node VMs
  final pulumi.Input<List<VirtualNetworkPropertiesResponseVmipPool>?>? vmipPool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsServers': ?dnsServers,
      'gateway': ?gateway,
      'infraVnetProfile':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetworkPropertiesResponseInfraVnetProfile,
            Map<String, dynamic>
          >(infraVnetProfile, (value) => value.toMap()),
      'ipAddressPrefix': ?ipAddressPrefix,
      'provisioningState': provisioningState,
      'status':
          pulumi.Input.mapInputValue<
            VirtualNetworkPropertiesResponseStatus,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
      'vipPool':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualNetworkPropertiesResponseVipPool>,
            List<Map<String, dynamic>>
          >(
            vipPool,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkPropertiesResponseVipPool,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vlanID': ?vlanID,
      'vmipPool':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualNetworkPropertiesResponseVmipPool>,
            List<Map<String, dynamic>>
          >(
            vmipPool,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkPropertiesResponseVmipPool,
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
        VirtualNetworkPropertiesResponseInfraVnetProfile.fromMap,
      ),
      ipAddressPrefix: pulumi.decodeOptionalInput(
        map['ipAddressPrefix'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeObjectInput(
        map['status'],
        VirtualNetworkPropertiesResponseStatus.fromMap,
      ),
      vipPool: pulumi.decodeOptionalInput(
        map['vipPool'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNetworkPropertiesResponseVipPool.fromMap,
        ),
      ),
      vlanID: pulumi.decodeOptionalInput(map['vlanID'], pulumi.decodeInt),
      vmipPool: pulumi.decodeOptionalInput(
        map['vmipPool'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNetworkPropertiesResponseVmipPool.fromMap,
        ),
      ),
    );
  }
}

// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'next_generation_firewall_virtual_network_strata_cloud_manager_network_profile_vnet_configuration.dart';

class const NextGenerationFirewallVirtualNetworkStrataCloudManagerNetworkProfile({
  /// A list of Azure Public IP Address IDs that can be used for Egress (Source) Network Address Translation.
  final pulumi.Input<List<String>?>? egressNatIpAddressIds,

  /// A list of Egress NAT IP addresses.
  final pulumi.Input<List<String>?>? egressNatIpAddresses,

  /// A list of Azure Public IP Address IDs.
  required final pulumi.Input<List<String>> publicIpAddressIds,

  /// A list of public IPs associated with this Next Generation Firewall.
  final pulumi.Input<List<String>?>? publicIpAddresses,

  /// A list of trusted ranges to use for the Network.
  final pulumi.Input<List<String>?>? trustedAddressRanges,

  /// A `vnetConfiguration` block as defined below.
  required final pulumi.Input<
    NextGenerationFirewallVirtualNetworkStrataCloudManagerNetworkProfileVnetConfiguration
  >
  vnetConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'egressNatIpAddressIds': ?egressNatIpAddressIds,
      'egressNatIpAddresses': ?egressNatIpAddresses,
      'publicIpAddressIds': publicIpAddressIds,
      'publicIpAddresses': ?publicIpAddresses,
      'trustedAddressRanges': ?trustedAddressRanges,
      'vnetConfiguration':
          pulumi.Input.mapInputValue<
            NextGenerationFirewallVirtualNetworkStrataCloudManagerNetworkProfileVnetConfiguration,
            Map<String, dynamic>
          >(vnetConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      egressNatIpAddressIds: pulumi.decodeOptionalInput(
        map['egressNatIpAddressIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      egressNatIpAddresses: pulumi.decodeOptionalInput(
        map['egressNatIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      publicIpAddressIds: pulumi.decodeInput(
        map['publicIpAddressIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      publicIpAddresses: pulumi.decodeOptionalInput(
        map['publicIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      trustedAddressRanges: pulumi.decodeOptionalInput(
        map['trustedAddressRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vnetConfiguration: pulumi.decodeObjectInput(
        map['vnetConfiguration'],
        NextGenerationFirewallVirtualNetworkStrataCloudManagerNetworkProfileVnetConfiguration
            .fromMap,
      ),
    );
  }
}

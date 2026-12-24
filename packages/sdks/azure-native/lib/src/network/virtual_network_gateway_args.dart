// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'address_space.dart';
import 'bgp_settings.dart';
import 'extended_location.dart';
import 'managed_service_identity.dart';
import 'sub_resource.dart';
import 'virtual_network_gateway_auto_scale_configuration.dart';
import 'virtual_network_gateway_ipconfiguration.dart';
import 'virtual_network_gateway_nat_rule.dart';
import 'virtual_network_gateway_policy_group.dart';
import 'virtual_network_gateway_sku.dart';
import 'vpn_client_configuration.dart';

/// {@template pulumi_network_virtual_network_gateway_args_doc}
/// The set of arguments for VirtualNetworkGateway.
/// {@endtemplate}
/// {@macro pulumi_network_virtual_network_gateway_args_doc}
class const VirtualNetworkGatewayArgs({
  /// ActiveActive flag.
  final pulumi.Input<bool?>? activeActive,

  /// Property to indicate if the Express Route Gateway serves traffic when there are multiple Express Route Gateways in the vnet
  final pulumi.Input<dynamic>? adminState,

  /// Configure this gateway to accept traffic from other Azure Virtual Networks. This configuration does not support connectivity to Azure Virtual WAN.
  final pulumi.Input<bool?>? allowRemoteVnetTraffic,

  /// Configures this gateway to accept traffic from remote Virtual WAN networks.
  final pulumi.Input<bool?>? allowVirtualWanTraffic,

  /// Autoscale configuration for virutal network gateway
  final pulumi.Input<VirtualNetworkGatewayAutoScaleConfiguration?>?
  autoScaleConfiguration,

  /// Virtual network gateway's BGP speaker settings.
  final pulumi.Input<BgpSettings?>? bgpSettings,

  /// The reference to the address space resource which represents the custom routes address space specified by the customer for virtual network gateway and VpnClient.
  final pulumi.Input<AddressSpace?>? customRoutes,

  /// disableIPSecReplayProtection flag.
  final pulumi.Input<bool?>? disableIPSecReplayProtection,

  /// Whether BGP is enabled for this virtual network gateway or not.
  final pulumi.Input<bool?>? enableBgp,

  /// EnableBgpRouteTranslationForNat flag.
  final pulumi.Input<bool?>? enableBgpRouteTranslationForNat,

  /// Whether dns forwarding is enabled or not.
  final pulumi.Input<bool?>? enableDnsForwarding,

  /// Whether private IP needs to be enabled on this gateway for connections or not.
  final pulumi.Input<bool?>? enablePrivateIpAddress,

  /// The extended location of type local virtual network gateway.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// The reference to the LocalNetworkGateway resource which represents local network site having default routes. Assign Null value in case of removing existing default site setting.
  final pulumi.Input<SubResource?>? gatewayDefaultSite,

  /// The type of this virtual network gateway.
  final pulumi.Input<dynamic>? gatewayType,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The identity of the virtual network gateway, if configured.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// IP configurations for virtual network gateway.
  final pulumi.Input<List<VirtualNetworkGatewayIPConfiguration>?>?
  ipConfigurations,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// NatRules for virtual network gateway.
  /// These are also available as standalone resources. Do not mix inline and standalone resource as they will conflict with each other, leading to resources deletion.
  final pulumi.Input<List<VirtualNetworkGatewayNatRule>?>? natRules,

  /// Property to indicate if the Express Route Gateway has resiliency model of MultiHomed or SingleHomed
  final pulumi.Input<dynamic>? resiliencyModel,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The reference to the VirtualNetworkGatewaySku resource which represents the SKU selected for Virtual network gateway.
  final pulumi.Input<VirtualNetworkGatewaySku?>? sku,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Customer vnet resource id. VirtualNetworkGateway of type local gateway is associated with the customer vnet.
  final pulumi.Input<String?>? vNetExtendedLocationResourceId,

  /// The name of the virtual network gateway.
  final pulumi.Input<String?>? virtualNetworkGatewayName,

  /// The reference to the VirtualNetworkGatewayPolicyGroup resource which represents the available VirtualNetworkGatewayPolicyGroup for the gateway.
  final pulumi.Input<List<VirtualNetworkGatewayPolicyGroup>?>?
  virtualNetworkGatewayPolicyGroups,

  /// The reference to the VpnClientConfiguration resource which represents the P2S VpnClient configurations.
  final pulumi.Input<VpnClientConfiguration?>? vpnClientConfiguration,

  /// The generation for this VirtualNetworkGateway. Must be None if gatewayType is not VPN.
  final pulumi.Input<dynamic>? vpnGatewayGeneration,

  /// The type of this virtual network gateway.
  final pulumi.Input<dynamic>? vpnType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeActive': ?activeActive,
      'adminState': ?adminState,
      'allowRemoteVnetTraffic': ?allowRemoteVnetTraffic,
      'allowVirtualWanTraffic': ?allowVirtualWanTraffic,
      'autoScaleConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetworkGatewayAutoScaleConfiguration,
            Map<String, dynamic>
          >(autoScaleConfiguration, (value) => value.toMap()),
      'bgpSettings':
          ?pulumi.Input.mapOptionalInputValue<
            BgpSettings,
            Map<String, dynamic>
          >(bgpSettings, (value) => value.toMap()),
      'customRoutes':
          ?pulumi.Input.mapOptionalInputValue<
            AddressSpace,
            Map<String, dynamic>
          >(customRoutes, (value) => value.toMap()),
      'disableIPSecReplayProtection': ?disableIPSecReplayProtection,
      'enableBgp': ?enableBgp,
      'enableBgpRouteTranslationForNat': ?enableBgpRouteTranslationForNat,
      'enableDnsForwarding': ?enableDnsForwarding,
      'enablePrivateIpAddress': ?enablePrivateIpAddress,
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'gatewayDefaultSite':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(gatewayDefaultSite, (value) => value.toMap()),
      'gatewayType': ?gatewayType,
      'id': ?id,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'ipConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualNetworkGatewayIPConfiguration>,
            List<Map<String, dynamic>>
          >(
            ipConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkGatewayIPConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'natRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualNetworkGatewayNatRule>,
            List<Map<String, dynamic>>
          >(
            natRules,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkGatewayNatRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resiliencyModel': ?resiliencyModel,
      'resourceGroupName': resourceGroupName,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetworkGatewaySku,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'tags': ?tags,
      'vNetExtendedLocationResourceId': ?vNetExtendedLocationResourceId,
      'virtualNetworkGatewayName': ?virtualNetworkGatewayName,
      'virtualNetworkGatewayPolicyGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualNetworkGatewayPolicyGroup>,
            List<Map<String, dynamic>>
          >(
            virtualNetworkGatewayPolicyGroups,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNetworkGatewayPolicyGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpnClientConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            VpnClientConfiguration,
            Map<String, dynamic>
          >(vpnClientConfiguration, (value) => value.toMap()),
      'vpnGatewayGeneration': ?vpnGatewayGeneration,
      'vpnType': ?vpnType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeActive: pulumi.decodeOptionalInput(
        map['activeActive'],
        pulumi.decodeBool,
      ),
      adminState: pulumi.decodeOptionalInput(
        map['adminState'],
        (value) => value,
      ),
      allowRemoteVnetTraffic: pulumi.decodeOptionalInput(
        map['allowRemoteVnetTraffic'],
        pulumi.decodeBool,
      ),
      allowVirtualWanTraffic: pulumi.decodeOptionalInput(
        map['allowVirtualWanTraffic'],
        pulumi.decodeBool,
      ),
      autoScaleConfiguration: pulumi.decodeOptionalObjectInput(
        map['autoScaleConfiguration'],
        VirtualNetworkGatewayAutoScaleConfiguration.fromMap,
      ),
      bgpSettings: pulumi.decodeOptionalObjectInput(
        map['bgpSettings'],
        BgpSettings.fromMap,
      ),
      customRoutes: pulumi.decodeOptionalObjectInput(
        map['customRoutes'],
        AddressSpace.fromMap,
      ),
      disableIPSecReplayProtection: pulumi.decodeOptionalInput(
        map['disableIPSecReplayProtection'],
        pulumi.decodeBool,
      ),
      enableBgp: pulumi.decodeOptionalInput(
        map['enableBgp'],
        pulumi.decodeBool,
      ),
      enableBgpRouteTranslationForNat: pulumi.decodeOptionalInput(
        map['enableBgpRouteTranslationForNat'],
        pulumi.decodeBool,
      ),
      enableDnsForwarding: pulumi.decodeOptionalInput(
        map['enableDnsForwarding'],
        pulumi.decodeBool,
      ),
      enablePrivateIpAddress: pulumi.decodeOptionalInput(
        map['enablePrivateIpAddress'],
        pulumi.decodeBool,
      ),
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      gatewayDefaultSite: pulumi.decodeOptionalObjectInput(
        map['gatewayDefaultSite'],
        SubResource.fromMap,
      ),
      gatewayType: pulumi.decodeOptionalInput(
        map['gatewayType'],
        (value) => value,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      ipConfigurations: pulumi.decodeOptionalInput(
        map['ipConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNetworkGatewayIPConfiguration.fromMap,
        ),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      natRules: pulumi.decodeOptionalInput(
        map['natRules'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNetworkGatewayNatRule.fromMap,
        ),
      ),
      resiliencyModel: pulumi.decodeOptionalInput(
        map['resiliencyModel'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(
        map['sku'],
        VirtualNetworkGatewaySku.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vNetExtendedLocationResourceId: pulumi.decodeOptionalInput(
        map['vNetExtendedLocationResourceId'],
        pulumi.decodeString,
      ),
      virtualNetworkGatewayName: pulumi.decodeOptionalInput(
        map['virtualNetworkGatewayName'],
        pulumi.decodeString,
      ),
      virtualNetworkGatewayPolicyGroups: pulumi.decodeOptionalInput(
        map['virtualNetworkGatewayPolicyGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNetworkGatewayPolicyGroup.fromMap,
        ),
      ),
      vpnClientConfiguration: pulumi.decodeOptionalObjectInput(
        map['vpnClientConfiguration'],
        VpnClientConfiguration.fromMap,
      ),
      vpnGatewayGeneration: pulumi.decodeOptionalInput(
        map['vpnGatewayGeneration'],
        (value) => value,
      ),
      vpnType: pulumi.decodeOptionalInput(map['vpnType'], (value) => value),
    );
  }
}
